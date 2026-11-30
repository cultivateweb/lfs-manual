#!/usr/bin/env python3
"""Turn the commands of the LFS 13.1-systemd book into a resumable build plan.

Usage: python3 -I scripts/gen_build.py book/book.json book/md5sums build/

Every package section keeps the book's commands verbatim. The only differences
are listed in the tables below: test suites that are skipped, blocks the book
itself marks as optional / for upgrades, and the blanks the book asks to fill in.
"""
import json
import os
import re
import shutil
import sys

book, md5sums, out = sys.argv[1:4]
secs = json.load(open(book, encoding='utf-8'))
by_id = {s['id']: s for s in secs}
files = [line.split()[1] for line in open(md5sums) if line.strip()]

ROOT_DISK = '/dev/vdb'       # the LFS disk while building
ROOT_PART = '/dev/vdb2'
BOOT_DISK_NAME = '/dev/vda'  # the same disk once LFS boots on its own
KVER = '7.1.8'
TIMEZONE = 'UTC'             # your own: a name from /usr/share/zoneinfo, for example Europe/Berlin
LOCALE = 'en_US.UTF-8'
ROOT_PASSWORD = 'lfs'

# Test suites. Book: Glibc, Binutils, GMP, MPFR are "critical, do not skip".
# They run but never stop the build: their results are reviewed from the logs.
RUN_TESTS = {
    'ch-system-glibc': {5, 6},
    'ch-system-binutils': {3, 4},
    'ch-system-gmp': {4, 5},
    'ch-system-mpfr': {2},
    'ch-system-mpc': {2},
}
# All other test suites are optional in the book and are skipped.
SKIP_TESTS = {
    'ch-system-zlib': {2}, 'ch-system-xz': {2}, 'ch-system-lz4': {1}, 'ch-system-zstd': {1},
    'ch-system-file': {2}, 'ch-system-pcre2': {2}, 'ch-system-m4': {2}, 'ch-system-bc': {2},
    'ch-system-flex': {2}, 'ch-system-tcl': {2}, 'ch-system-expect': {4}, 'ch-system-dejagnu': {2},
    'ch-system-pkgconf': {3}, 'ch-system-attr': {2}, 'ch-system-acl': {2}, 'ch-system-libcap': {2},
    'ch-system-libxcrypt': {3}, 'ch-system-gawk': {3}, 'ch-system-gcc': {4, 5, 6}, 'ch-system-sed': {2},
    'ch-system-psmisc': {2}, 'ch-system-gettext': {2}, 'ch-system-bison': {2}, 'ch-system-grep': {3},
    'ch-system-bash': {2, 3}, 'ch-system-libtool': {2}, 'ch-system-gdbm': {2}, 'ch-system-gperf': {2},
    'ch-system-expat': {2}, 'ch-system-inetutils': {3}, 'ch-system-less': {2}, 'ch-system-perl': {3},
    'ch-system-autoconf': {2}, 'ch-system-automake': {2}, 'ch-system-openssl': {2}, 'ch-system-libelf': {2},
    'ch-system-libffi': {2}, 'ch-system-mpdecimal': {2}, 'ch-system-Python': {3},
    'ch-system-coreutils': {3, 4, 5, 6, 7}, 'ch-system-diffutils': {2}, 'ch-system-findutils': {2},
    'ch-system-groff': {2}, 'ch-system-gzip': {2}, 'ch-system-kbd': {4}, 'ch-system-make': {2},
    'ch-system-patch': {2}, 'ch-system-tar': {3}, 'ch-system-texinfo': {2}, 'ch-system-vim': {3, 4},
    'ch-system-dbus': {2}, 'ch-system-man-db': {2}, 'ch-system-procps': {2},
    'ch-system-util-linux': {2, 3}, 'ch-system-e2fsprogs': {3},
}
# Blocks the book describes as optional, for upgrades, or as shell restarts.
SKIP_OTHER = {
    'ch-system-glibc': {9, 10, 11, 12,  # upgrading on a running LFS only
                        16,             # "alternatively, all locales"
                        19},            # tzselect is interactive
    'ch-system-gmp': {0},               # 32-bit build only
    'ch-system-bash': {5},              # exec bash: every step starts a new shell anyway
    'ch-system-texinfo': {5},           # "if dir ever needs to be recreated"
    'ch-system-vim': {9},               # interactive :options
    'ch-system-e2fsprogs': {8},         # only for tools that do not know a feature
    'ch-system-grub': {5, 6, 7, 8, 9, 10, 11, 12},  # UEFI: this disk boots through BIOS
    'ch-system-shadow': set(),
    'ch-tools-createfiles': {5},        # exec bash
}
REPLACE = {
    ('ch-system-glibc', 20): f'ln -sfv /usr/share/zoneinfo/{TIMEZONE} /etc/localtime',
    ('ch-system-shadow', 10): f"echo 'root:{ROOT_PASSWORD}' | chpasswd",
    ('ch-system-groff', 0): 'PAGE=A4 ./configure --prefix=/usr',
    ('ch-system-systemd', 3): """echo 'NAME="Linux From Scratch"' > /etc/os-release""",
}
TARBALL_EXCEPTIONS = {
    'ch-tools-libstdcpp': 'gcc-16.2.0.tar.xz',
    'ch-tools-linux-headers': f'linux-{KVER}.tar.xz',
    'ch-bootable-kernel': f'linux-{KVER}.tar.xz',
    'ch-system-libelf': 'elfutils-0.195.tar.bz2',
}
SHORT_NAMES = {'ch-tools-binutils-pass1': 'binutils-pass1', 'ch-tools-gcc-pass1': 'gcc-pass1',
               'ch-tools-binutils-pass2': 'binutils-pass2', 'ch-tools-gcc-pass2': 'gcc-pass2'}


def title_num(s):
    m = re.match(r'(\d+)\.(\d+)\.\s+(.*)', s['title'])
    return (int(m[1]), int(m[2]), m[3]) if m else None


def find_tarball(sec):
    if sec['id'] in TARBALL_EXCEPTIONS:
        name = TARBALL_EXCEPTIONS[sec['id']]
        if name not in files:
            sys.exit(f'{name} not in md5sums')
        return name
    title = title_num(sec)[2].split(' - ')[0].strip()
    want = title.lower().replace('d-bus', 'dbus').replace('_', '-')
    cand = [f for f in files
            if re.sub(r'\.(tar\.\w+|tgz)$', '', f).lower().replace('_', '-') in
            (want, re.sub(r'^(tcl|expect)-', r'\1', want) + '-src', re.sub(r'^(tcl|expect)-', r'\1', want),
             want.replace('sqlite-', 'sqlite-autoconf-'))]
    if len(cand) != 1:
        sys.exit(f'cannot find tarball for {sec["title"]!r}: {cand}')
    return cand[0]


def render(sec, wrap_all=False):
    """Book commands of a section after applying the tables."""
    sid = sec['id']
    out_lines = []
    for i, block in enumerate(sec['blocks']):
        block = block.rstrip('\n')
        if '\xa0' in block:
            sys.exit(f'non-breaking space in {sid} block {i}')
        if (sid, i) in REPLACE:
            out_lines += [f'# --- block {i} (blank filled in / trimmed) ---', REPLACE[(sid, i)]]
            continue
        if i in SKIP_OTHER.get(sid, ()):
            out_lines.append(f'# --- block {i}: skipped, optional or not for this setup ---')
            continue
        if i in SKIP_TESTS.get(sid, ()):
            out_lines.append(f'# --- block {i}: test suite skipped ---')
            continue
        if i in RUN_TESTS.get(sid, ()):
            out_lines += [f'# --- block {i}: test, never stops the build ---', 'set +e', block,
                          'echo "[test block %d finished: exit $?]"' % i, 'set -e']
            continue
        out_lines += [f'# --- block {i} ---', block]
    text = '\n'.join(out_lines) + '\n'
    return text


plan = []
os.makedirs(os.path.join(out, 'steps'), exist_ok=True)


def add(step_id, stage, tarball, body):
    order = len(plan) + 1
    name = f'{order:03d}-{step_id}'
    with open(os.path.join(out, 'steps', name + '.sh'), 'w', encoding='utf-8') as f:
        f.write(body)
    plan.append((name, stage, tarball or '-'))


def blocks(sid, wanted):
    return '\n'.join(by_id[sid]['blocks'][i].rstrip('\n') for i in wanted) + '\n'


# ---------- chapters 2-4: prepare the builder VM ----------
add('prep-builder', 'root', None, r'''# Book 2.2: /bin/sh must be bash, awk must be gawk, yacc must be bison.
# Debian 13 ignores "dpkg-reconfigure dash", so the link is changed directly. A builder made of LFS
# (BUILDER=lfs, scripts/vm-common.sh) has all three links already, and no update-alternatives.
ln -sfv bash /usr/bin/sh
if command -v update-alternatives >/dev/null; then update-alternatives --set awk /usr/bin/gawk; fi
ls -l /bin/sh /usr/bin/awk /usr/bin/yacc
''')
add('version-check', 'root', None, blocks('ch-partitioning-hostreqs', [0]) + r'''
# stop here if the book's own check reports a problem
bash version-check.sh 2>&1 | tee version-check.out
if grep -q '^ERROR\|FATAL' version-check.out; then echo 'version check failed'; exit 1; fi
''')
add('partition', 'root', None, rf'''# Book 2.4-2.7: GPT with a BIOS boot partition plus one root partition, as in the
# book's grub.cfg example. The target is the empty second virtual disk of the VM.
if ! blkid {ROOT_PART} >/dev/null 2>&1; then
  [ -z "$(lsblk -no PARTTYPE {ROOT_DISK} | tr -d '[:space:]')" ] || {{ echo 'disk is not empty'; exit 1; }}
  sfdisk {ROOT_DISK} <<'SF'
label: gpt
size=1MiB, type=21686148-6449-6E6F-744E-656564454649, name="BIOS boot"
type=0FC63DAF-8483-4772-8E79-3D69D8477DE4, name="LFS root"
SF
  udevadm settle
  mkfs -v -t ext4 {ROOT_PART}
fi
mkdir -pv $LFS
mountpoint -q $LFS || mount -v -t ext4 {ROOT_PART} $LFS
grep -q "^{ROOT_PART} " /etc/fstab || echo "{ROOT_PART} $LFS ext4 defaults 0 0" >> /etc/fstab
chown root:root $LFS
chmod 755 $LFS
lsblk -f {ROOT_DISK}
''')
add('sources', 'root', None, r'''# Book 3.1: same files as wget-list, from the official mirror's single archive.
mkdir -pv $LFS/sources
chmod -v a+wt $LFS/sources
cd $LFS/sources
if [ ! -e .unpacked ]; then
  wget -nv -c -O /root/lfs-packages-13.1.tar https://ftp.osuosl.org/pub/lfs/lfs-packages/lfs-packages-13.1.tar
  tar -xf /root/lfs-packages-13.1.tar --strip-components=1 -C $LFS/sources
  touch .unpacked
fi
cp -v /opt/lfs-build/md5sums md5sums.book
md5sum -c md5sums.book
rm -f /root/lfs-packages-13.1.tar
chown root:root $LFS/sources/*
''')
add('layout-and-user', 'root', None,
    blocks('ch-tools-creatingminlayout', [0, 1]) + blocks('ch-preps-addinguser', [0, 2]) +
    blocks('ch-preps-settingenviron', [2]))
add('lfs-environment', 'lfs', None, blocks('ch-preps-settingenviron', [0, 1, 5]))

# ---------- chapters 5, 6: cross toolchain and temporary tools, as user lfs ----------
for s in secs:
    n = title_num(s)
    if n and n[0] in (5, 6) and s['id'] != 'ch-tools-generalinstructions':
        short = SHORT_NAMES.get(s['id'], s['id'].replace('ch-tools-', ''))
        add(f'ch{n[0]}-{short}', 'lfs', find_tarball(s), render(s))

# ---------- chapter 7: chroot ----------
add('ch7-ownership', 'root', None, blocks('ch-tools-changingowner', [0]))
add('ch7-dirs', 'chroot', None, render(by_id['ch-tools-creatingdirs']))
add('ch7-files', 'chroot', None, render(by_id['ch-tools-createfiles']))
for sid in ['gettext', 'bison', 'perl', 'zlib', 'mpdecimal', 'Python', 'texinfo', 'util-linux']:
    s = by_id['ch-tools-' + sid]
    add(f'ch7-{sid.lower()}', 'chroot', find_tarball(s), render(s))
add('ch7-cleanup', 'chroot', None, blocks('ch-tools-cleanup', [0, 1, 2]))
add('ch7-backup', 'root', None, blocks('ch-tools-cleanup', [4]) + r'''# Book 7.15 backup, with zstd instead of xz and without the sources.
cd $LFS
tar --zstd --exclude=./sources -cpf /root/lfs-temp-tools-13.1-systemd.tar.zst .
ls -lh /root/lfs-temp-tools-13.1-systemd.tar.zst
''')

# ---------- chapter 8: the real system ----------
for s in secs:
    n = title_num(s)
    if not n or n[0] != 8 or s['id'] in ('ch-system-pkgmgt', 'ch-system-stripping', 'ch-system-cleanup'):
        continue
    add('ch8-' + s['id'].replace('ch-system-', '').lower(), 'chroot', find_tarball(s), render(s))
# "strip" reports non-ELF files as errors and the book says to ignore that.
add('ch8-stripping', 'chroot', None, 'set +e\n' + blocks('ch-system-stripping', [0]))
add('ch8-cleanup', 'chroot', None, 'set +e\n' + blocks('ch-system-cleanup', [0, 1, 2, 3]))

# ---------- chapter 9: system configuration ----------
# Block 0 of 9.2.1, "systemctl disable systemd-networkd-wait-online", is only "If you will not use
# systemd-networkd for network configuration". This system does use it, so the block is not taken.
add('ch9-network', 'chroot', None, r'''cat > /etc/systemd/network/10-eth-dhcp.network << "EOF"
[Match]
Name=en*

[Network]
DHCP=ipv4

[DHCPv4]
UseDomains=true
EOF
echo "lfs" > /etc/hostname
cat > /etc/hosts << "EOF"
# Begin /etc/hosts

127.0.0.1 localhost lfs
::1       localhost ip6-localhost ip6-loopback
ff02::1   ip6-allnodes
ff02::2   ip6-allrouters

# End /etc/hosts
EOF
''')
add('ch9-console-locale', 'chroot', None, blocks('ch-config-console', [0]) + rf'''cat > /etc/locale.conf << "EOF"
LANG={LOCALE}
EOF
''' + blocks('ch-config-locale', [4]) + blocks('ch-config-inputrc', [0]) +
    blocks('ch-config-shells', [0]) + blocks('ch-config-systemd-custom', [0]))

# ---------- chapter 10: make it bootable ----------
add('ch10-fstab', 'chroot', None, rf'''cat > /etc/fstab << "EOF"
# Begin /etc/fstab

# file system  mount-point  type     options             dump  fsck
#                                                              order

{BOOT_DISK_NAME}2      /            ext4     defaults            1     1

# End /etc/fstab
EOF
''')
# Kernel: the book's menuconfig list, applied without the menu, over defconfig
# plus the kernel's own preset for running inside a KVM virtual machine.
ENABLE = ('PSI CGROUPS MEMCG CGROUP_SCHED RELOCATABLE RANDOMIZE_BASE STACKPROTECTOR '
          'STACKPROTECTOR_STRONG NET INET IPV6 DEVTMPFS DEVTMPFS_MOUNT DMIID SYSFB_SIMPLEFB TTY DRM '
          'DRM_PANIC DRM_FBDEV_EMULATION DRM_SIMPLEDRM FRAMEBUFFER_CONSOLE INOTIFY_USER TMPFS '
          'TMPFS_POSIX_ACL PCI PCI_MSI IOMMU_SUPPORT IRQ_REMAP X86_X2APIC '
          'VIRTIO_PCI VIRTIO_BLK VIRTIO_NET EXT4_FS').split()
DISABLE = ('WERROR PSI_DEFAULT_DISABLED IKHEADERS RT_GROUP_SCHED EXPERT UEVENT_HELPER '
           'FW_LOADER_USER_HELPER LEGACY_TIOCSTI').split()
kernel = by_id['ch-bootable-kernel']['blocks']
add('ch10-kernel', 'chroot', f'linux-{KVER}.tar.xz', kernel[0] + rf'''
make defconfig
make kvm_guest.config
for o in {' '.join(ENABLE)}; do scripts/config --enable $o; done
for o in {' '.join(DISABLE)}; do scripts/config --disable $o; done
scripts/config --set-str DRM_PANIC_SCREEN kmsg
make olddefconfig
# the book says the system may not boot without these: prove they took effect
bad=0
for o in {' '.join(ENABLE)}; do grep -q "^CONFIG_$o=y" .config || {{ echo "NOT ENABLED: $o"; bad=1; }}; done
for o in {' '.join(DISABLE)}; do ! grep -q "^CONFIG_$o=y" .config || {{ echo "NOT DISABLED: $o"; bad=1; }}; done
grep -q '^CONFIG_DRM_PANIC_SCREEN="kmsg"' .config || {{ echo 'NOT SET: DRM_PANIC_SCREEN'; bad=1; }}
[ "$bad" = 0 ]
''' + '\n'.join(kernel[i].rstrip('\n') for i in (2, 3, 5, 6, 7, 8)) + '\n')
add('ch10-grub', 'chroot', None, rf'''grub-install {ROOT_DISK} --target=i386-pc
cat > /boot/grub/grub.cfg << "EOF"
# Begin /boot/grub/grub.cfg
set default=0
set timeout=5

insmod part_gpt
insmod ext2

set root=(hd0,2)
set gfxpayload=1024x768x32

menuentry "GNU/Linux, Linux {KVER}-lfs-13.1-systemd" {{
        linux   /boot/vmlinuz-{KVER}-lfs-13.1-systemd root={BOOT_DISK_NAME}2 ro console=ttyS0,115200 console=tty0
}}
EOF
''')

# ---------- chapter 11: the end ----------
end = by_id['ch-finish-theend']['blocks']
add('ch11-release', 'chroot', None,
    blocks('ch-finish-theend', [0, 1, 2]).replace('<your name here>', 'first-try'))
add('ch11-unmount', 'root', None, blocks('ch-finish-reboot', [1]) + 'sync\nfstrim -v $LFS || true\numount -v $LFS\n')

with open(os.path.join(out, 'plan.tsv'), 'w') as f:
    for row in plan:
        f.write('\t'.join(row) + '\n')
# The book's checksums go with the plan: the sources step checks every archive against them.
shutil.copyfile(md5sums, os.path.join(out, 'md5sums'))

# Safety net: nothing test-like may slip through outside the RUN_TESTS blocks, and
# no blank placeholder from the book may be left in a generated step. The reverse
# holds too: a block skipped as a test must really look like one.
problems = []
for table in (SKIP_TESTS, RUN_TESTS):
    for sid, idxs in table.items():
        for i in idxs:
            if not re.search(r'check|test|tester|dummy|ulimit|Timed out|\^FAIL|\^PASS', by_id[sid]['blocks'][i]):
                problems.append(f'{sid} block {i} is not a test: {by_id[sid]["blocks"][i][:50]!r}')
for name, _, _ in plan:
    text = open(os.path.join(out, 'steps', name + '.sh'), encoding='utf-8').read()
    live = []
    skipping_test = False
    for line in text.splitlines():
        if line == 'set +e':
            skipping_test = True
        elif line == 'set -e':
            skipping_test = False
        elif not skipping_test:
            live.append(line)
    live = '\n'.join(live)
    if re.search(r'^\s*(make( -k| -j\S+)* (check|test|tests)\b|ninja test|make test_harness)', live, re.M):
        problems.append(f'{name}: test command left')
    if re.search(r'<(xxx|yyy|zzz|paper_size|network-device-name|your name here|ll>_<CC)', live):
        problems.append(f'{name}: placeholder left')
if problems:
    sys.exit('\n'.join(problems))
print(len(plan), 'steps,', len(set(t for _, _, t in plan)) - 1, 'different archives')
