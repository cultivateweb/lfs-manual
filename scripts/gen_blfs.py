#!/usr/bin/env python3
"""Turn chosen pages of the BLFS 13.1-systemd book into resumable build plans, one per stage.

Usage:
  python3 -I scripts/gen_blfs.py 1 blfs/book.json blfs/build
  python3 -I scripts/gen_blfs.py 2 blfs/book.json blfs/build2

Stage 1 is built from the builder VM (Debian), through chroot: LFS cannot download over https
yet. The system gets the BLFS shell startup files, trusted certificates, downloads over https
(wget, curl), remote login (OpenSSH), sudo, and a normal user who may use sudo.

Stage 2 is built inside the booted LFS system, with nothing but its own tools: it downloads the
sources with its own wget, builds itself a new kernel with the options a firewall needs, and
installs iptables with the book's personal firewall.

As in gen_build.py for LFS, the book's commands are kept verbatim. The only differences are in
the tables below: which blocks of a page run, which are skipped and why, small changes, and the
blanks filled in.
"""
import json
import os
import re
import sys

stage, book, out = int(sys.argv[1]), sys.argv[2], sys.argv[3]
secs = json.load(open(book, encoding='utf-8'))
by_id = {s['id']: s for s in secs}
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

USER = 'lfs'             # the normal user; in group wheel, so the Sudo page's rule lets it use sudo
USER_PASSWORD = 'lfs'
SRC = '/sources/blfs'    # BLFS sources inside the LFS system
CHROOT_PLAN = '/sources/blfs-build'  # where the driver copies the stage 1 plan for chroot
UNITS = 'blfs-systemd-units-20251204'
# The book gives no MD5 sum for this download; it was computed from the official file on 2026-11-28.
UNITS_DL = {'url': f'https://www.linuxfromscratch.org/blfs/downloads/13.1-systemd/{UNITS}.tar.xz',
            'md5': '5e36b19bcc9a817051a88c4167b51030', 'file': f'{UNITS}.tar.xz'}

# Pages of each stage in build order, and the blocks of each page that run.
STAGE1 = [
    ('libunistring', [0, 1]),
    ('libidn2', [0, 1]),
    ('libpsl', [0, 1]),
    ('libtasn1', [0, 1]),
    ('p11-kit', [0, 1, 2, 3]),
    ('make-ca', [0, 1, 2, 3, 7]),
    ('wget', [0, 1, 2]),
    ('curl', [0, 1]),
    ('openssh', [0, 1, 2, 3, 5, 7]),
    ('sudo', [0, 1, 2, 3]),
]
PROFILE = ('postlfs-config-profile', [0, 1, 2, 3, 4, 5, 6, 7, 9, 10, 11])
STAGE2 = [
    ('iptables', [0, 1, 2, 4]),
]
# Every block of these pages that does not run is listed here, with the reason.
SKIP = {
    ('libtasn1', 2): 'API documentation, optional',
    ('make-ca', 4): 'example: adding the CAcert roots',
    ('make-ca', 5): 'example: distrusting a CA',
    ('make-ca', 6): 'sets the variable for the current shell only; block 7 sets it for every login',
    ('openssh', 4): 'done on the laptop instead: its public key goes into authorized_keys (step "user")',
    ('openssh', 6): 'for Linux-PAM only; it is not installed',
    ('sudo', 4): 'for Linux-PAM only; it is not installed',
    ('postlfs-config-profile', 8): '~/.profile is read only by shells other than bash',
    ('iptables', 3): 'example for a router between the Internet and a local network; '
                     'this system is a single computer: block 2, the personal firewall',
}
# The personal firewall of the book lets nothing in that this computer did not ask for, so it
# would lock out the SSH logins of stage 1. Its section "BusyBox" says how to let a service in:
# "add the following lines into the script before the logging rules"; "which ports you have to
# open depends on your needs".
SSH_RULE = '''# Let in logins over SSH: OpenSSH from stage 1 is the one service this computer offers.
iptables -A INPUT -p tcp --dport 22 -j ACCEPT

'''
# Small changes: (old, new) the book itself asks for, or (old, new, why).
CHANGE = {
    # "If you want each new user to have this file automatically, just change the output of
    # the command to /etc/skel/.bash_profile"; the same is said for the other two files.
    ('postlfs-config-profile', 7): ('cat > ~/.bash_profile', 'cat > /etc/skel/.bash_profile'),
    ('postlfs-config-profile', 9): ('cat > ~/.bashrc', 'cat > /etc/skel/.bashrc'),
    ('postlfs-config-profile', 10): ('cat > ~/.bash_logout', 'cat > /etc/skel/.bash_logout'),
    ('iptables', 2): ('# Log everything else.', SSH_RULE + '# Log everything else.',
                      'the SSH port is let in, "before the logging rules", as the book\'s section '
                      '"BusyBox" says to do for a service'),
}
# Lines put in front of a block.
BEFORE = {
    # "simply change to the directory, and as the root user, execute ... make install-<unit>"
    ('openssh', 7): f'cd {SRC}/{UNITS}',
    ('iptables', 4): f'cd {SRC}/{UNITS}',
    # BLFS 3, "Configuring for Adding Users": "create an /etc/skel directory and make sure it
    # is writable only by the system administrator"
    ('postlfs-config-profile', 7): 'install -v -dm755 /etc/skel',
}
# Required and recommended dependencies that are not built, with the reason.
WAIVED = {
    ('curl', 'nghttp2'): 'the book: needed for Rust to use the system cURL; Rust is not built',
}
# Kernel options to check besides the ones a page lists. The iptables page: "The above options
# are enough for running Creating a Personal Firewall With iptables below": they switch on, by
# default, the filter table and the conntrack match that the firewall script uses. Proved here
# before the long build, not found missing at boot.
KERNEL_ALSO = {
    'iptables': ['IP_NF_IPTABLES_LEGACY', 'IP_NF_FILTER', 'NETFILTER_XT_MATCH_CONNTRACK'],
}
# What the marks of the book's kernel menus ask for. "Up to you" marks are left as they are.
KERNEL_ON = ('[*]', '<*>', '<*/M>', '{*/M}', '-*-')
KERNEL_OFF = ('[ ]', '< >')

plan = []
downloads = []
os.makedirs(os.path.join(out, 'steps'), exist_ok=True)
for f in os.listdir(os.path.join(out, 'steps')):
    os.unlink(os.path.join(out, 'steps', f))


def add(step_id, where, tarball, body):
    name = f'{len(plan) + 1:03d}-{step_id}'
    with open(os.path.join(out, 'steps', name + '.sh'), 'w', encoding='utf-8') as f:
        f.write(body)
    plan.append((name, where, tarball or '-'))


def render(sid, wanted):
    """The page's blocks after applying the tables. Each block is followed by a check:
    the book chains commands with &&, and bash's "set -e" does not stop on a failure in the
    middle of such a chain."""
    sec = by_id[sid]
    lines = []
    for i, block in enumerate(sec['blocks']):
        key = (sid, i)
        if (i in wanted) == (key in SKIP):
            sys.exit(f'{sid} block {i}: must be either run or skipped with a reason')
        if key in SKIP:
            lines.append(f'# --- block {i}: skipped: {SKIP[key]} ---')
            continue
        text = block['text'].rstrip('\n')
        if '\xa0' in text:
            sys.exit(f'non-breaking space in {sid} block {i}')
        note = ''
        if key in CHANGE:
            old, new, *why = CHANGE[key]
            if text.count(old) != 1:
                sys.exit(f'{sid} block {i}: {old!r} not found exactly once')
            text = text.replace(old, new)
            note = f' (changed: {why[0]})' if why else f' (changed, as the book says: {old!r} -> {new!r})'
        lines.append(f'# --- block {i}{note} ---')
        if key in BEFORE:
            lines.append(BEFORE[key])
        lines.append(text)
        lines.append(f'rc=$?; [ $rc -eq 0 ] || {{ echo "block {i} failed: exit $rc"; exit $rc; }}')
    for i in wanted:
        if i >= len(sec['blocks']):
            sys.exit(f'{sid} has no block {i}')
    return '\n'.join(lines) + '\n'


def header(sec):
    lines = [f'# BLFS 13.1-systemd, {sec["chapter"]}: {sec["title"]} (page "{sec["id"]}")']
    for d in sec.get('downloads', []):
        lines.append(f'# {d["kind"]}: {d["url"]}' + (f'  md5 {d["md5"]}' if d.get('md5') else ''))
    for dep in sec.get('deps', {}).values():
        lines.append(f'# {dep["text"][:300]}')
    return '\n'.join(lines) + '\n'


def check_deps(pages, earlier):
    """Required and recommended dependencies must be built before the page: in an earlier
    stage or earlier in this one."""
    in_plan = [sid for sid, _ in pages]
    problems = []
    for n, (sid, _) in enumerate(pages):
        deps = by_id[sid].get('deps', {})
        for kind in ('required', 'recommended'):
            for dep in deps.get(kind, {}).get('ids', []):
                if dep in earlier or dep in in_plan[:n]:
                    continue
                if dep in in_plan and dep in deps[kind]['runtime']:
                    continue  # needed only when the program runs: built later in this stage
                if (sid, dep) in WAIVED:
                    continue
                problems.append(f'{sid}: {kind} dependency {dep} is not built before it')
    if problems:
        sys.exit('\n'.join(problems))


def main_download(sid):
    main = [d for d in by_id[sid]['downloads'] if d['kind'] == 'main']
    if len(main) != 1 or not main[0].get('md5'):
        sys.exit(f'{sid}: expected one main download with an MD5 sum, got {main}')
    return main[0]


def sources_step(n, where, dls):
    """Download the sources of stage n and check them against the book's MD5 sums: in Debian
    for stage 1 (where = root), in the LFS system itself later on (where = system)."""
    downloads.extend(dls)
    lines = '\n'.join(f'{d["md5"]}  {d["file"]}  {d["url"]}' for d in dls)
    if where == 'root':
        intro = f'''# BLFS sources of this stage go to {SRC} inside the LFS system. Each file is checked
# against the MD5 sum the book gives on its page.'''
        path = f'$LFS{SRC}'
    else:
        intro = f'''# BLFS sources of this stage go to {SRC}. The LFS system downloads them itself, with the
# wget it got in stage 1, and checks each file against the MD5 sum the book gives on its page.'''
        path = SRC
    add('sources', where, None, f'''{intro}
mkdir -pv {path}
cd {path}
cat > md5sums.stage{n} << "EOF"
{lines}
EOF
while read -r md5 file url; do
  if [ ! -e "$file" ]; then
    wget -nv -O "$file.part" "$url"
    mv -v "$file.part" "$file"
  fi
done < md5sums.stage{n}
cut -d' ' -f1-3 md5sums.stage{n} | md5sum -c
''')


def once(text, old, new):
    if text.count(old) != 1:
        sys.exit(f'{old!r} not found exactly once in the LFS kernel step')
    return text.replace(old, new)


def kernel_step(sid, suffix):
    """LFS chapter 10.3 again: the commands of the LFS build's kernel step, with the options
    page sid asks for added to the configuration. The files it replaces are kept as *suffix."""
    rows = [r.rstrip('\n').split('\t') for r in open(os.path.join(ROOT, 'build', 'plan.tsv'))]
    name, _, tarball = [r for r in rows if r[0].endswith('-ch10-kernel')][0]
    text = open(os.path.join(ROOT, 'build', 'steps', name + '.sh'), encoding='utf-8').read()
    version = re.fullmatch(r'linux-(.+)\.tar\.xz', tarball)[1]
    on, off = [], []
    for k in by_id[sid]['kernel']:
        if k['want'] in KERNEL_ON:
            on.append(k['name'])
        elif k['want'] in KERNEL_OFF:
            off.append(k['name'])
        elif not k['want'].startswith(('< /', '[ /')):
            sys.exit(f'{sid}: kernel option {k["name"]} {k["want"]}: no rule for this mark')
    check = on + KERNEL_ALSO.get(sid, [])
    text = once(text, 'make olddefconfig\n', f'''# BLFS 13.1, page "{sid}", "Kernel Configuration": the options it asks for.
for o in {' '.join(on)}; do scripts/config --enable $o; done
''' + (f'for o in {" ".join(off)}; do scripts/config --disable $o; done\n' if off else '') +
        'make olddefconfig\n')
    text = once(text, '[ "$bad" = 0 ]\nmake\n', f'''[ "$bad" = 0 ]
# BLFS: prove its options took effect, and what its firewall script uses besides them
for o in {' '.join(check)}; do grep -Eq "^CONFIG_$o=(y|m)$" .config || {{ echo "NOT ENABLED: $o"; bad=1; }}; done
''' + (f'for o in {" ".join(off)}; do ! grep -Eq "^CONFIG_$o=(y|m)$" .config || {{ echo "NOT DISABLED: $o"; bad=1; }}; done\n' if off else '') +
        '[ "$bad" = 0 ]\nmake\n')
    boot = re.findall(r'^cp -iv \S+ (/boot/\S+)$', text, re.M)
    if len(boot) != 3:
        sys.exit(f'expected 3 files copied to /boot, found {boot}')
    keep = ' '.join(boot + [f'/lib/modules/{version}'])
    text = once(text, 'make modules_install\n', f'''# The new kernel replaces what LFS installed. Keep what works now, once, to put it back by
# hand if the new kernel does not boot (README: "Если новое ядро не загрузится").
for f in {keep}; do
  [ -e $f{suffix} ] || cp -a $f $f{suffix}
done
ls -ld /boot/*{suffix} /lib/modules/*{suffix}
# The book's "cp -iv" asks before it replaces a file, and nobody is here to answer.
rm -fv {' '.join(boot)}
# Modules of the old kernel must not stay next to the new ones.
rm -rf /lib/modules/{version}
make modules_install
''')
    text += f'''# What changed in the configuration, for the log (a script that comes with the kernel).
scripts/diffconfig {boot[2]}{suffix} {boot[2]}
'''
    return '../' + tarball, f'''# Stage 2, the kernel: LFS 13.1 chapter 10.3 "Linux-{version}" once more, with the same commands
# as when LFS was built (build/steps/{name}.sh), plus the options the BLFS page "{sid}" asks for.
# The system runs the new kernel after the next boot.
''' + text


def stage1():
    check_deps(STAGE1, [])

    # ---------- sources: downloaded in Debian, checked against the book's MD5 sums ----------
    sources_step(1, 'root', [main_download(sid) for sid, _ in STAGE1] + [UNITS_DL])
    add('systemd-units', 'chroot', None, f'''# BLFS 2: "It is recommended that you keep the package source directory around until
# completion of your BLFS system." Other pages run "make install-<unit>" in it.
cd {SRC}
rm -rf {UNITS}
tar -xf {UNITS}.tar.xz
ls {UNITS}
''')

    # ---------- chapter 3: the shell startup files ----------
    sid, wanted = PROFILE
    add('bash-startup-files', 'chroot', None, header(by_id[sid]) + render(sid, wanted) + '''# BLFS 3: files put in /etc/skel "should be writable only by the owner" and "unreadable by
# group and other".
chmod -v 600 /etc/skel/.bash_profile /etc/skel/.bashrc /etc/skel/.bash_logout
# "You can then copy /etc/skel/.bash_profile to the home directories of already existing
# users, including root"
cp -v /etc/skel/.bash_profile /etc/skel/.bashrc /etc/skel/.bash_logout /root/
''')

    # ---------- the packages ----------
    for sid, wanted in STAGE1:
        sec = by_id[sid]
        add(sid, 'chroot', main_download(sid)['file'], header(sec) + render(sid, wanted))

    # ---------- the normal user ----------
    add('user', 'chroot', None, f'''# BLFS 3, "Configuring for Adding Users": useradd -m copies /etc/skel into the new home.
# In group wheel, so the rule from the Sudo page (%wheel ALL=(ALL) ALL) lets it use sudo.
id {USER} >/dev/null 2>&1 || useradd -m -G wheel -s /bin/bash {USER}
echo '{USER}:{USER_PASSWORD}' | chpasswd
# BLFS OpenSSH page: log in with a key instead of a password. The key pair is made on the
# computer that runs the VMs (vm/ssh/lfs_ed25519, by scripts/vm-create.sh). Only its public
# half comes here: scripts/build-push.sh puts it next to the plan as authorized_keys.
install -v -d -m 700 -o {USER} -g {USER} /home/{USER}/.ssh
install -v -m 600 -o {USER} -g {USER} {CHROOT_PLAN}/authorized_keys /home/{USER}/.ssh/authorized_keys
id {USER}
ls -la /home/{USER}
''')

    # ---------- leave the disk ready to boot on its own ----------
    add('unmount', 'root', None, f'''# As at the end of the LFS build: take away what the chroot needed, then flush the disk.
for d in dev/pts dev/shm dev run proc sys; do
  if mountpoint -q $LFS/$d; then umount -v $LFS/$d; fi
done
rm -rf $LFS{CHROOT_PLAN}
sync
fstrim -v $LFS || true
''')


def stage2():
    check_deps(STAGE2, [sid for sid, _ in STAGE1] + [PROFILE[0]])
    sources_step(2, 'system', [main_download(sid) for sid, _ in STAGE2])
    tarball, body = kernel_step('iptables', '.before-firewall')
    add('kernel', 'system', tarball, body)
    for sid, wanted in STAGE2:
        sec = by_id[sid]
        add(sid, 'system', main_download(sid)['file'], header(sec) + render(sid, wanted))


if stage == 1:
    stage1()
elif stage == 2:
    stage2()
else:
    sys.exit(f'no stage {stage}')

with open(os.path.join(out, 'plan.tsv'), 'w') as f:
    for row in plan:
        f.write('\t'.join(row) + '\n')

# Safety net, as in gen_build.py: no blank from the book may be left in a step that runs,
# and no test suite may run unnoticed.
problems = []
for name, _, _ in plan:
    text = open(os.path.join(out, 'steps', name + '.sh'), encoding='utf-8').read()
    live = '\n'.join(l for l in text.splitlines() if not l.lstrip().startswith('#'))
    if re.search(r'<(newuser|username|UID|GID|ll>_<CC)[^>]*>|REMOTE_(USER|HOST)NAME|\bWAN1\b', live):
        problems.append(f'{name}: blank from the book left')
    if re.search(r'^\s*(make( -k| -j\S+)* (check|test|tests)\b|ninja test)', live, re.M):
        problems.append(f'{name}: test command left')
if problems:
    sys.exit('\n'.join(problems))
print(len(plan), 'steps,', len(downloads), 'downloads')
