#!/usr/bin/env python3
"""Turn chosen pages of the BLFS 13.1-systemd book into resumable build plans, one per stage.

Usage:
  python3 -I scripts/gen_blfs.py 1 blfs/book.json blfs/build
  python3 -I scripts/gen_blfs.py 2 blfs/book.json blfs/build2
  python3 -I scripts/gen_blfs.py 3 blfs/book.json blfs/build3

Stage 1 is built from the builder VM (Debian), through chroot: LFS cannot download over https
yet. The system gets the BLFS shell startup files, trusted certificates, downloads over https
(wget, curl), remote login (OpenSSH), sudo, and a normal user who may use sudo.

Stage 2 is built inside the booted LFS system, with nothing but its own tools: it downloads the
sources with its own wget, builds itself a new kernel with the options a firewall needs, and
installs iptables with the book's personal firewall.

Stage 3, graphics, is built inside the booted LFS system too. The goal is the book's own test
on the page "Xorg-7 Testing and Configuration": a normal user types startx and gets the window
manager twm with three xterm windows and an xclock. The book has the user start Xorg without
root rights; that needs logins through Linux-PAM and systemd rebuilt with it, so those come
first, then everything Xorg needs, with the dependencies the book requires and recommends.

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
STAGE3 = [
    # Logins through Linux-PAM. Its page: "Shadow and Systemd must be reinstalled and
    # reconfigured after installing and configuring Linux PAM."
    ('linux-pam', [1, 4, 6, 7]),
    ('shadow', [0, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11]),
    ('systemd', [1, 2, 3, 4, 5, 6]),
    # Polkit, which systemd recommends at runtime, and what it needs.
    ('duktape', [0, 1]),
    ('icu', [2, 3, 4]),
    ('libxml2', [0, 1, 5, 6]),
    ('DocBook', [0, 1, 2, 3]),
    ('docbook-xsl', [0, 2, 4]),
    ('libxslt', [0, 1]),
    ('docutils', [1, 2]),
    ('glib2', [2, 3, 4, 5, 6, 8]),
    ('shared-mime-info', [0, 1]),
    ('desktop-file-utils', [1, 2, 3]),
    ('polkit', [0, 1, 2, 3]),
    # Xorg, in the order of its chapter, with what its packages need from other chapters.
    ('xorg7', [0, 1, 3, 4]),
    ('util-macros', [0, 1]),
    ('xorgproto', [0, 1]),
    ('libXau', [0, 1]),
    ('libXdmcp', [0, 1]),
    ('xcb-proto', [0, 1]),
    ('libxcb', [0, 1]),
    ('libpng', [0, 1, 2]),
    ('freetype2', [1, 2]),
    ('libuv', [0, 2]),
    ('libarchive', [0, 1, 2]),
    ('nghttp2', [0, 1]),
    ('cmake', [0, 1]),
    ('graphite2', [0, 1, 2, 3, 5]),
    ('harfbuzz', [0, 1]),
    ('fontconfig', [0, 1]),
    ('xorg7-lib', [0, 1, 2, 5]),
    ('dbus', [0, 1, 3]),
    ('libxcvt', [0, 1]),
    ('xcb-util', [0, 1]),
    ('libdrm', [0, 1]),
    ('Mako', [0, 1]),
    ('libyaml', [0, 1]),
    ('cython', [0, 1]),
    ('PyYAML', [0, 1]),
    ('llvm', [0, 1, 2, 3, 4, 6]),
    ('mesa', [1, 2, 4]),
    ('xbitmaps', [0, 1]),
    ('xorg7-app', [0, 1, 2, 4, 6]),
    ('luit', [0, 1]),
    ('xcursor-themes', [0, 1]),
    ('xorg7-font', [0, 1, 2, 4]),
    ('xkeyboard-config', [0, 2]),
    ('pixman', [0, 1]),
    ('libepoxy', [0, 1]),
    ('libtirpc', [0, 1]),
    ('xorg-server', [1, 2]),
    ('mtdev', [0, 1]),
    ('libevdev', [0, 1]),
    ('libinput', [0, 1]),
    ('xorg-libinput-driver', [0, 1]),
    ('twm', [0, 1]),
    ('TTF-and-OTF-fonts', [0]),
    ('xterm2', [0, 1, 2]),
    ('xclock', [0, 1]),
    ('xinit', [0, 1]),
]
# Pages that download their own sources, with the book's commands: a list of files with their
# MD5 sums, and wget.
SELF_DOWNLOAD = ('xorg7-lib', 'xorg7-app', 'xorg7-font')
# Files from a page's "Additional Downloads" that the blocks which run use.
EXTRA = {
    'glib2': ['gobject-introspection-1.86.0.tar.xz'],
    'libpng': ['libpng-1.6.58-apng.patch.gz'],
    'docbook-xsl': ['docbook-xsl-nons-1.79.2-stack_fix-1.patch'],
    'llvm': ['llvm-22.1.8-upstream_fix-1.patch'],
    'mesa': ['mesa-add_xdemos-5.patch'],
}
# The book gives no MD5 sum for these downloads; computed from the official files on 2026-11-29.
OWN_MD5 = {
    'docbook-xsl-nons-1.79.2-stack_fix-1.patch': '8457bd6ee6b06fbc6dc540e1b096f766',
    'llvm-22.1.8-upstream_fix-1.patch': '9149a344a225b5a6ee626ed2d3b23c4b',
    'mesa-add_xdemos-5.patch': '03458f7d5bd20fe185a1c62ec122ca10',
}
# The page "TTF and OTF fonts" installs "the Dejavu fonts" as its example, and xterm needs "a
# monospace TTF or OTF font such as Dejavu fonts". The book links to their download folder only:
# this is the newest release there; its MD5 sum was computed from the official file on 2026-11-29.
DEJAVU_DL = {'url': 'https://downloads.sourceforge.net/project/dejavu/dejavu/2.37/dejavu-fonts-ttf-2.37.tar.bz2',
             'md5': 'd0efec10b9f110a32e9b8f796e21782c', 'file': 'dejavu-fonts-ttf-2.37.tar.bz2'}
# The blocks of the three pages SELF_DOWNLOAD that start "a subshell that will exit on error"
# and leave it again. In a script, "bash -e" would read its commands from its input, not from
# the lines that follow it. The step stops at the first error anyway: blfs/driver/step.sh runs
# it under "set -e".
SUBSHELL = 'starts a shell that stops at the first error; a script stops so already (set -e in step.sh)'
SUBSHELL_EXIT = 'leaves that shell, which is not started'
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
    # stage 3
    ('linux-pam', 0): 'for building the documentation with Lynx; the documentation tools are not installed',
    ('linux-pam', 2): 'only to run the test suite, which is not run',
    ('linux-pam', 3): 'removes the file of block 2, which is not made',
    ('linux-pam', 5): 'pre-built documentation, optional',
    ('shadow', 2): 'the man pages were installed in LFS; installing them again is optional',
    ('systemd', 0): 'for a previous version of systemd; LFS installed this same version, 261.2',
    ('systemd', 7): 'only after /etc/profile.d was changed while a desktop runs',
    ('icu', 0): 'example: which libraries a program needs',
    ('icu', 1): 'example: which libraries a program uses directly',
    ('libxml2', 2): 'documentation, needs Doxygen',
    ('libxml2', 3): 'the test suite, which is not run',
    ('libxml2', 4): 'for the test suite, which is not run',
    ('docbook-xsl', 1): 'documentation, optional',
    ('docbook-xsl', 3): 'documentation, optional',
    ('docbook-xsl', 5): 'example: another version of the stylesheets, which nothing here needs',
    ('docutils', 0): 'removes files of a previous version; docutils was not installed before',
    ('glib2', 0): 'optional patch: choosing which log messages are shown',
    ('glib2', 1): 'for a previous version of GLib; it was not installed before',
    ('glib2', 7): 'API documentation, needs Gi-DocGen',
    ('desktop-file-utils', 0): 'for an upgrade from an older version; it was not installed before',
    ('xorg7', 2): 'only for the shell zsh; the shell here is bash',
    ('xcb-proto', 2): 'for an upgrade from version 1.15.1 or lower; it was not installed before',
    ('libxcb', 2): 'only if the package was built as a normal user; here root builds it',
    ('freetype2', 0): 'documentation, optional',
    ('freetype2', 3): 'documentation, optional',
    ('libuv', 1): 'man page, needs sphinx',
    ('libuv', 3): 'man page, needs sphinx',
    ('graphite2', 4): 'documentation, optional',
    ('graphite2', 6): 'documentation, optional',
    ('fontconfig', 2): 'pre-generated documentation, optional',
    ('xorg7-lib', 3): 'results of the test suites, which are not run',
    ('xorg7-lib', 4): SUBSHELL,
    ('xorg7-lib', 6): SUBSHELL_EXIT,
    ('xorg7-lib', 7): 'only for a prefix other than /usr',
    ('dbus', 2): 'only for a DESTDIR install',
    ('dbus', 4): 'the test suite, which is not run',
    ('dbus', 5): 'example: services kept outside /usr/share/dbus-1/services; there are none',
    ('dbus', 6): 'optional: starting the session bus from a startup script',
    ('dbus', 7): 'goes with block 6',
    ('llvm', 5): 'the test suite, which is not run',
    ('mesa', 0): 'finds out the video card to choose the drivers; it is known here: the standard '
                 'VGA card of QEMU (scripts/run-lfs.sh), and pciutils is not built',
    ('mesa', 3): 'the test suite, which is not run',
    ('mesa', 5): 'documentation, optional',
    ('xorg7-app', 3): SUBSHELL,
    ('xorg7-app', 5): SUBSHELL_EXIT,
    ('xorg7-font', 3): SUBSHELL,
    ('xorg7-font', 5): SUBSHELL_EXIT,
    ('xorg7-font', 6): 'only if XORG_PREFIX is not /usr',
    ('xkeyboard-config', 1): 'for an upgrade from version 2.44 or earlier; it was not installed before',
    ('xorg-server', 0): 'the TearFree patch, only to work around a tearing picture',
    ('libinput', 2): 'documentation, only with -D documentation=true',
}
# The Xorg introduction page: "If you've decided to use the standard /usr prefix, you must omit
# the remainder of this page and continue at util-macros".
for i in range(5, 11):
    SKIP[('xorg7', i)] = 'for a prefix other than /usr; the book: with /usr, "omit the remainder of this page"'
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
    # "The BLFS editors recommend using the /usr prefix. Choose your installation prefix, and
    # set the XORG_PREFIX variable"
    ('xorg7', 0): ('"<PREFIX>"', '"/usr"', 'the prefix /usr, which "the BLFS editors recommend"'),
    # The page's note "Choosing Mesa Drivers": "all the available drivers are built. That will
    # almost always work. However, it is not efficient. Depending on your video hardware, you
    # probably need only specific drivers."
    ('mesa', 2): [
        ('-D platforms=x11,wayland', '-D platforms=x11',
         'only x11: "in BLFS currently only Gnome and KDE can use wayland. If you are not going to '
         'use one of those desktop environments then you probably only want x11"'),
        ('-D gallium-drivers=auto ', '-D gallium-drivers=llvmpipe ',
         'only llvmpipe: QEMU\'s standard VGA card has no 3D driver, and llvmpipe is "using CPU for '
         '3D rasterization ... it should be only used if the GPU is not supported by other drivers"'),
        ('-D vulkan-drivers=auto ', '-D vulkan-drivers="" ',
         'no Vulkan drivers: "use -D vulkan-drivers="" if you\'ve not installed and you don\'t plan '
         'to install Vulkan-Loader"'),
    ],
}
# Lines put in front of a block.
BEFORE = {
    # "simply change to the directory, and as the root user, execute ... make install-<unit>"
    ('openssh', 7): f'cd {SRC}/{UNITS}',
    ('iptables', 4): f'cd {SRC}/{UNITS}',
    # BLFS 3, "Configuring for Adding Users": "create an /etc/skel directory and make sure it
    # is writable only by the system administrator"
    ('postlfs-config-profile', 7): 'install -v -dm755 /etc/skel',
    ('TTF-and-OTF-fonts', 0): '# The book\'s example, the DejaVu fonts (DEJAVU_DL in gen_blfs.py): this step runs in their unpacked folder.',
}
for sid in SELF_DOWNLOAD:
    # The list of files and the folder of downloads go next to the other BLFS sources. A step that
    # is run again starts with an empty folder: the book's "mkdir" stops if it is there.
    BEFORE[(sid, 0)] = f'cd {SRC}'
    BEFORE[(sid, 1)] = f'rm -rf {sid.split("-")[1]}'
# Required and recommended dependencies that are not built, with the reason.
WAIVED = {
    ('curl', 'nghttp2'): 'the book: needed for Rust to use the system cURL; Rust is not built',
    # Mesa's recommended list says what each one is for. Only llvmpipe is built (CHANGE above),
    # and LLVM, "required for the llvmpipe ... drivers", is built; make-ca came in stage 1.
    ('mesa', 'glslang'): 'the book: "required for Vulkan support"; no Vulkan drivers are built',
    ('mesa', 'libva'): 'the book: "VA-API support for some gallium drivers"; llvmpipe is not one of them',
    ('mesa', 'wayland-protocols'): 'the book: "required for Plasma, GNOME"; only x11 is built',
    ('mesa', 'spirv-llvm-translator'): 'the book: "required for the Intel iris gallium driver"; not built',
    ('mesa', 'vulkan-loader'): 'the book: "required for the zink gallium driver"; not built',
    ('mesa', 'cbindgen'): 'the book: "required for the Nouveau Vulkan driver"; not built',
    ('mesa', 'rust-bindgen'): 'the book: "required for the Nouveau Vulkan driver"; not built',
}
# Kernel options to check besides the ones a page lists. The iptables page: "The above options
# are enough for running Creating a Personal Firewall With iptables below": they switch on, by
# default, the filter table and the conntrack match that the firewall script uses. Proved here
# before the long build, not found missing at boot.
KERNEL_ALSO = {
    'iptables': ['IP_NF_IPTABLES_LEGACY', 'IP_NF_FILTER', 'NETFILTER_XT_MATCH_CONNTRACK'],
}
# Pages whose kernel options are not all for this system: the ones taken from them, and why.
KERNEL_PICK = {
    # Its list is one option per video card driver. "For llvmpipe or softpipe, CONFIG_DRM_VGEM
    # is required ... it's more convenient to build it as a part of the kernel image."
    'mesa': ['DRM', 'DRM_VGEM'],
    # The driver for the video card of the virtual machine: "DRM Support for bochs dispi vga
    # interface (qemu stdvga)". The simple frame buffer, "a fallback in case the dedicated
    # driver fails", is on already: LFS asks for it.
    'xorg-server': ['DRM', 'DRM_BOCHS', 'SYSFB_SIMPLEFB', 'DRM_SIMPLEDRM'],
    # The second list on the page: "If you want to test this package with full coverage".
    'libevdev': ['INPUT', 'INPUT_EVDEV'],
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
        notes = []
        changes = CHANGE.get(key, [])
        for old, new, *why in changes if isinstance(changes, list) else [changes]:
            if text.count(old) != 1:
                sys.exit(f'{sid} block {i}: {old!r} not found exactly once')
            text = text.replace(old, new)
            notes.append(f'changed: {why[0]}' if why else f'changed, as the book says: {old!r} -> {new!r}')
        if len(notes) == 1:
            lines.append(f'# --- block {i} ({notes[0]}) ---')
        elif notes:
            lines.append(f'# --- block {i} (changed) ---')
            lines += [f'# {n}' for n in notes]
        else:
            lines.append(f'# --- block {i} ---')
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


def kernel_options(sid):
    """The options of page sid to switch on and off: the ones KERNEL_PICK takes from it, or
    else every option whose mark asks for it."""
    names = [k['name'] for k in by_id[sid]['kernel']]
    if sid in KERNEL_PICK:
        for o in KERNEL_PICK[sid]:
            if o not in names:
                sys.exit(f'{sid}: kernel option {o} is not on the page')
        return KERNEL_PICK[sid], []
    on, off = [], []
    for k in by_id[sid]['kernel']:
        if k['want'] in KERNEL_ON:
            on.append(k['name'])
        elif k['want'] in KERNEL_OFF:
            off.append(k['name'])
        elif not k['want'].startswith(('< /', '[ /')):
            sys.exit(f'{sid}: kernel option {k["name"]} {k["want"]}: no rule for this mark')
    return list(dict.fromkeys(on)), list(dict.fromkeys(off))


def kernel_step(sids, suffix, check_note, intro):
    """LFS chapter 10.3 again: the commands of the LFS build's kernel step, with the options
    the pages sids ask for added to the configuration. The files it replaces are kept as
    *suffix."""
    rows = [r.rstrip('\n').split('\t') for r in open(os.path.join(ROOT, 'build', 'plan.tsv'))]
    name, _, tarball = [r for r in rows if r[0].endswith('-ch10-kernel')][0]
    text = open(os.path.join(ROOT, 'build', 'steps', name + '.sh'), encoding='utf-8').read()
    version = re.fullmatch(r'linux-(.+)\.tar\.xz', tarball)[1]
    config, check, check_off = '', [], []
    for sid in sids:
        on, off = kernel_options(sid)
        which = 'the options chosen from it (KERNEL_PICK in gen_blfs.py)' if sid in KERNEL_PICK \
            else 'the options it asks for'
        config += f'''# BLFS 13.1, page "{sid}", "Kernel Configuration": {which}.
for o in {' '.join(on)}; do scripts/config --enable $o; done
''' + (f'for o in {" ".join(off)}; do scripts/config --disable $o; done\n' if off else '')
        check += [o for o in on + KERNEL_ALSO.get(sid, []) if o not in check]
        check_off += [o for o in off if o not in check_off]
    text = once(text, 'make olddefconfig\n', config + 'make olddefconfig\n')
    off = check_off
    text = once(text, '[ "$bad" = 0 ]\nmake\n', f'''[ "$bad" = 0 ]
# BLFS: {check_note}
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
    return '../' + tarball, intro.format(version=version, name=name) + text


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
    tarball, body = kernel_step(['iptables'], '.before-firewall',
                                'prove its options took effect, and what its firewall script uses besides them',
                                '''# Stage 2, the kernel: LFS 13.1 chapter 10.3 "Linux-{version}" once more, with the same commands
# as when LFS was built (build/steps/{name}.sh), plus the options the BLFS page "iptables" asks for.
# The system runs the new kernel after the next boot.
''')
    add('kernel', 'system', tarball, body)
    for sid, wanted in STAGE2:
        sec = by_id[sid]
        add(sid, 'system', main_download(sid)['file'], header(sec) + render(sid, wanted))


def stage3_downloads():
    """The sources of stage 3 with their MD5 sums, and the tarball of each page's step."""
    dls, tarballs = [], {}
    used = set()
    for sid, _ in STAGE3:
        if sid in SELF_DOWNLOAD or not by_id[sid].get('downloads') and sid != 'TTF-and-OTF-fonts':
            tarballs[sid] = None
            continue
        if sid == 'TTF-and-OTF-fonts':
            dls.append(DEJAVU_DL)
            tarballs[sid] = DEJAVU_DL['file']
            continue
        main = main_download(sid)
        dls.append(main)
        tarballs[sid] = main['file']
        for file in EXTRA.get(sid, []):
            found = [d for d in by_id[sid]['downloads'] if d['file'] == file]
            if len(found) != 1:
                sys.exit(f'{sid}: no download {file}')
            d = dict(found[0])
            if d.get('md5') and file in OWN_MD5:
                sys.exit(f'{file}: the book gives an MD5 sum now; drop it from OWN_MD5')
            d['md5'] = d.get('md5') or OWN_MD5[file]
            used.add(file)
            dls.append(d)
    if set(OWN_MD5) - used:
        sys.exit(f'OWN_MD5 has files nothing downloads: {set(OWN_MD5) - used}')
    return dls, tarballs


def stage3():
    earlier = [sid for sid, _ in STAGE1 + STAGE2] + [PROFILE[0]]
    check_deps(STAGE3, earlier)
    dls, tarballs = stage3_downloads()
    sources_step(3, 'system', dls)
    # The new kernel starts from LFS's configuration again: stage 2's options go in once more.
    sids = ['iptables'] + [sid for sid, _ in STAGE3 if by_id[sid].get('kernel')]
    tarball, body = kernel_step(sids, '.before-graphics', 'prove the options of these pages took effect',
                                f'''# Stage 3, the kernel: LFS 13.1 chapter 10.3 "Linux-{{version}}" once more, with the same commands
# as when LFS was built (build/steps/{{name}}.sh), plus the options of stage 2 (page "iptables")
# and of the pages {', '.join(f'"{s}"' for s in sids[1:])}.
# The system runs the new kernel after the next boot.
''')
    add('kernel', 'system', tarball, body)
    for sid, wanted in STAGE3:
        add(sid, 'system', tarballs[sid], header(by_id[sid]) + render(sid, wanted))


if stage == 1:
    stage1()
elif stage == 2:
    stage2()
elif stage == 3:
    stage3()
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
    if re.search(r'<(newuser|username|UID|GID|ll>_<CC|PREFIX|version|user)[^>]*>|REMOTE_(USER|HOST)NAME|\bWAN1\b', live):
        problems.append(f'{name}: blank from the book left')
    if re.search(r'^\s*(make( -k| -j\S+)* (check|test|tests)\b|ninja test)', live, re.M):
        problems.append(f'{name}: test command left')
if problems:
    sys.exit('\n'.join(problems))
print(len(plan), 'steps,', len(downloads), 'downloads')
