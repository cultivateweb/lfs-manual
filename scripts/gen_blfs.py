#!/usr/bin/env python3
"""Turn chosen pages of the BLFS 13.1-systemd book into resumable build plans, one per stage.

Usage:
  python3 -I scripts/gen_blfs.py 1 blfs/book.json blfs/build
  python3 -I scripts/gen_blfs.py 2 blfs/book.json blfs/build2
  python3 -I scripts/gen_blfs.py 3 blfs/book.json blfs/build3
  python3 -I scripts/gen_blfs.py 4 blfs/book.json blfs/build4
  python3 -I scripts/gen_blfs.py 5 blfs/book.json blfs/build5
  python3 -I scripts/gen_blfs.py 6 blfs/book.json blfs/build6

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

Stage 4 is Git, built inside the LFS system as well, with what its page recommends: Rust, and
libssh2 for Rust. Many later pages need Rust too: the image loaders of GTK and librsvg are
written in it. cURL is built again first: its page recommends nghttp2, "required to use the
system cURL in Rustc", and nghttp2 came only in stage 3.

Stage 5 is the Xfce desktop, built inside the LFS system: the core packages of the book's
chapter "Xfce Desktop" in the order given there, the terminal xfce4-terminal from "Xfce
Applications", and everything they require and recommend. The goal is the page xfce4-session,
"Starting Xfce4": user lfs writes ~/.xinitrc and types startx.

Stage 6 is thunar-volman, the last package of the core of "Xfce Desktop": it "enables automatic
management of removable drives and media". Its page recommends Gvfs at runtime; Gvfs requires
Gcr 4, which recommends GTK 4, and recommends UDisks: about 80 pages, with everything they
require and recommend. Some of them ask for kernel options the kernel does not have yet (FUSE,
the device mapper of LVM2 and cryptsetup, UDMABUF of GTK 4), so the kernel is built again, as
in stage 3. Mesa is built again too, after Vulkan-Loader, as that page says, with a Vulkan driver.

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
STAGE4 = [
    # cURL again, with the same blocks as in stage 1: nghttp2, which its page recommends
    # ("required to use the system cURL in Rustc"), is there now, from stage 3.
    ('curl', [0, 1]),
    ('libssh2', [0, 1, 2]),
    ('rust', [0, 1, 2, 6, 7, 8, 9, 10]),
    ('git', [0, 3]),
]
STAGE5 = [
    # Libraries from other chapters that the Xfce packages need, about in the order of need.
    ('fribidi', [0, 1]),
    ('cairo', [0, 1]),
    ('pango', [0, 3]),
    ('graphviz', [0, 1, 2]),
    ('vala', [0, 1]),
    ('libxfce4util', [0, 1]),
    ('xfconf', [0, 1]),
    ('gsettings-desktop-schemas', [0, 1]),
    ('at-spi2-core', [0, 1]),
    # The image loaders of GTK: gdk-pixbuf with glycin, which runs them in a sandbox (bubblewrap).
    ('bubblewrap', [0, 2]),
    ('lcms2', [0, 1]),
    ('libseccomp', [0, 1]),
    ('nasm', [1, 2]),
    ('libaom', [0, 1, 2]),
    ('libde265', [0, 1]),
    ('x265', [0, 1, 2]),
    ('libheif', [0, 1]),
    ('brotli', [0, 1]),
    ('giflib', [0, 1]),
    ('highway', [0, 1]),
    ('libjpeg', [0, 1]),
    ('libjxl', [0, 1]),
    ('gdk-pixbuf', [0, 2]),
    ('cargo-c', [0, 1, 2, 3]),
    ('librsvg', [0, 1, 3]),
    ('glycin', [1, 2, 4]),
    ('gdk-pixbuf', [0, 2]),
    # GTK 3 and what it needs. Its icon theme, which it needs "at runtime", requires GTK.
    ('hicolor-icon-theme', [0, 1]),
    ('iso-codes', [0, 1]),
    ('wayland', [0, 1]),
    ('wayland-protocols', [0, 1]),
    ('libxkbcommon', [0, 1, 2]),
    ('gtk3', [0, 1]),
    ('adwaita-icon-theme', [0, 1]),
    ('startup-notification', [0, 1]),
    # The chapter "Xfce Desktop", in its order, with what each package needs just before it.
    ('libxfce4ui', [0, 1]),
    ('exo', [0, 1]),
    ('garcon', [0, 1]),
    ('libwnck', [0, 1]),
    ('xfce4-dev-tools', [0, 1]),
    ('hwdata', [0, 1]),
    ('libdisplay-info', [0, 1]),
    ('libxfce4windowing', [0, 1]),
    ('xfce4-panel', [0, 1]),
    ('libgudev', [0, 1]),
    ('libogg', [0, 1]),
    ('libvorbis', [0, 1]),
    ('alsa-lib', [0, 2]),
    ('gstreamer10', [0, 2]),
    ('perl-class-inspector', [0, 1]),
    ('perl-file-sharedir-install', [0, 1]),
    ('perl-file-sharedir', [0, 1]),
    ('perl-xml-parser', [0, 1]),
    ('intltool', [0, 1, 2]),
    ('sound-theme-freedesktop', [0, 1]),
    ('libcanberra', [0, 1, 2]),
    ('libnotify', [0, 2]),
    # libnotify needs a notification daemon when it runs; for Xfce it is this one, from the
    # chapter "Xfce Applications".
    ('xfce4-notifyd', [0, 1]),
    ('thunar', [0, 1]),
    ('tumbler', [0, 1]),
    ('xfce4-appfinder', [0, 1]),
    ('libusb', [0, 2]),
    ('upower', [0, 1]),
    ('xfce4-power-manager', [0, 1]),
    ('perl-xml-simple', [0, 1]),
    ('icon-naming-utils', [0, 1]),
    ('gnome-icon-theme', [0, 1]),
    ('libxklavier', [0, 1]),
    ('xfce4-settings', [0, 1]),
    ('xfdesktop', [0, 1]),
    ('xfwm4', [0, 1]),
    ('glu', [0, 1]),
    ('xscreensaver', [0, 1, 2]),
    # Required by AccountsService, though its page does not say so (ERRATA_DEPS).
    ('json-c', [0, 2]),
    ('accountsservice', [1, 2, 3, 4]),
    ('polkit-gnome', [0, 1, 2, 3]),
    ('xfce4-session', [0, 1, 2]),
    # A terminal, from the chapter "Xfce Applications", and what it needs.
    ('fast_float', [0, 1]),
    ('fmt', [0, 2]),
    ('nettle', [0, 1]),
    ('gnutls', [0, 1]),
    ('simdutf', [0, 1]),
    ('vte', [0, 2]),
    ('xfce4-terminal', [0, 1, 2]),
]
STAGE6 = [
    # GnuPG, which Gcr recommends, and what it needs. OpenLDAP: only its client part.
    ('libgpg-error', [0, 1]),
    ('libgcrypt', [0, 1]),
    ('libassuan', [0, 2]),
    ('libksba', [0, 1]),
    ('npth', [0, 1]),
    ('lmdb', [0, 1]),
    ('cyrus-sasl', [0, 1, 2, 3]),
    ('openldap', [0, 1]),
    ('pinentry', [0, 1]),
    ('gnupg2', [0, 2]),
    # GTK 4, which Gcr 4 recommends, and what it requires and recommends.
    ('graphene', [0, 1]),
    ('pycairo', [0, 1]),
    ('pygobject3', [1, 2]),
    ('cdparanoia', [0, 1]),
    ('gst10-plugins-base', [0, 1]),
    ('libdvdread', [0, 1, 2]),
    ('libdvdnav', [0, 1, 2]),
    ('libva', [0, 1]),
    ('svt-av1', [0, 2]),
    ('soundtouch', [0, 1]),
    ('gst10-plugins-bad', [0, 1]),
    ('spirv-headers', [0, 1]),
    ('spirv-tools', [0, 1]),
    ('glslang', [0, 1]),
    ('glslc', [0, 1, 2]),
    ('vulkan-headers', [0, 1]),
    ('vulkan-loader', [0, 2]),
    # Built again: the page Vulkan-Loader says so (AGAIN).
    ('mesa', [1, 2, 4]),
    ('gtk4', [0, 3]),
    # What GTK 4 recommends at runtime: gst-plugins-good and xdg-desktop-portal, and what they need.
    ('flac', [0, 1]),
    ('lame', [0, 1, 2]),
    ('glib-networking', [0, 1]),
    ('libsoup3', [0, 1, 2, 3]),
    ('which', [0, 1]),
    ('libvpx', [1, 2, 3]),
    ('mpg123', [0, 1]),
    ('opus', [0, 1]),
    ('libsndfile', [0, 1, 3]),
    ('speex', [0, 1, 2, 3]),
    ('pulseaudio', [0, 1, 2]),
    ('gst10-plugins-good', [0, 1]),
    ('fuse3', [0, 3, 4]),
    ('json-glib', [0, 1, 3]),
    ('libical', [0, 3]),
    ('bluez', [0, 1, 2]),
    ('sbc', [0, 1]),
    ('v4l-utils', [1, 2]),
    ('pipewire', [0, 1]),
    ('lua', [0, 1, 2]),
    ('wireplumber', [0, 1, 2, 3, 4]),
    ('xdg-desktop-portal', [0, 2]),
    ('gnome-desktop', [0, 1]),
    ('xdg-desktop-portal-gtk', [0, 1]),
    # libsecret and Gcr, which Gvfs requires, and GNOME Keyring, which libsecret needs at runtime.
    ('libsecret', [0, 2]),
    ('gcr', [1, 3]),
    ('gnome-keyring', [0, 1]),
    ('gcr4', [0, 2]),
    # The rest of what Gvfs recommends: libcdio, libsoup (above) and UDisks.
    ('libcdio', [1, 2, 3, 4]),
    ('libaio', [0, 2, 3]),
    ('lvm2', [0, 5, 6]),
    ('popt', [0, 2]),
    ('cryptsetup', [0, 1]),
    ('keyutils', [0, 1]),
    ('libatasmart', [0, 1]),
    ('pathspec', [0, 1]),
    ('vcs_versioning', [0, 1]),
    ('setuptools_scm', [0, 1]),
    ('pluggy', [0, 1]),
    ('poetry-core', [0, 1]),
    ('tomlkit', [0, 1]),
    ('trove-classifiers', [0, 1, 2]),
    ('hatchling', [0, 1]),
    ('pygments', [0, 1]),
    ('libbytesize', [0, 1]),
    ('libnvme', [0, 1]),
    ('libblockdev', [0, 1]),
    ('udisks2', [0, 1]),
    ('gvfs', [0, 1]),
    ('thunar-volman', [0, 1]),
]
# Dependencies a page misses, from the book's errata, https://www.linuxfromscratch.org/blfs/errata/13.1-systemd/
# check_deps takes them as required.
ERRATA_DEPS = {
    ('accountsservice', 'json-c'): '"json-c is a required dependency of accountservice but it\'s missed in BLFS 13.1"',
}
# Dependencies the book says are needed only when the program runs, in words the parser does not
# take as such. check_deps lets them come later in the stage.
AT_RUNTIME = {
    ('xdg-desktop-portal', 'xdg-desktop-portal-gtk'): '"a backend is needed at runtime for this package to be of any use"',
}
# Pages built in an earlier stage and again in a later one, and why.
AGAIN = {
    'mesa': 'the page Vulkan-Loader: "If this package is being installed on a system where Mesa has already '
            'been installed previously, please rebuild Mesa-26.1.7 after this package to install Vulkan graphics drivers"',
}
# Pages built twice, with the dependency built in between. gdk-pixbuf recommends glycin:
# "circular: build gdk-pixbuf without glycin first, then build glycin with all its recommended
# dependencies, and rebuild gdk-pixbuf again".
CIRCULAR = {'gdk-pixbuf': 'glycin'}
# Pages whose build chain itself runs the tests. The Perl modules: "This module uses the
# standard build and installation instructions", which are "perl Makefile.PL && make && make test".
TESTS_RUN = ('perl-class-inspector', 'perl-file-sharedir-install', 'perl-file-sharedir',
             'perl-xml-parser', 'perl-xml-simple')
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
    'libssh2': ['libssh2-1.11.1-security_fixes-1.patch'],
    'libxkbcommon': ['libxkbcommon-1.13.2-upstream_fix-1.patch'],
    'alsa-lib': ['alsa-ucm-conf-1.2.16.1.tar.bz2'],
    'libcanberra': ['libcanberra-0.30-wayland-1.patch'],
    'polkit-gnome': ['polkit-gnome-0.105-consolidated_fixes-1.patch'],
    'cyrus-sasl': ['cyrus-sasl-2.1.28-gcc15_fixes-1.patch'],
    'openldap': ['openldap-2.7.0-consolidated-1.patch'],
    'cdparanoia': ['cdparanoia-III-10.2-gcc_fixes-1.patch'],
    'libsoup3': ['libsoup-3.6.6-upstream_fixes-1.patch'],
    'libvpx': ['libvpx-1.16.0-security_fix-1.patch'],
    'speex': ['speexdsp-1.2.1.tar.gz'],
    'lua': ['lua-5.4.8-shared_library-1.patch'],
    'libcdio': ['libcdio-paranoia-10.2+2.0.2.tar.bz2'],
}
# The book gives no MD5 sum for these downloads; computed from the official files on 2026-11-29.
OWN_MD5 = {
    'docbook-xsl-nons-1.79.2-stack_fix-1.patch': '8457bd6ee6b06fbc6dc540e1b096f766',
    'llvm-22.1.8-upstream_fix-1.patch': '9149a344a225b5a6ee626ed2d3b23c4b',
    'mesa-add_xdemos-5.patch': '03458f7d5bd20fe185a1c62ec122ca10',
    'libssh2-1.11.1-security_fixes-1.patch': '523ce01f0c109b5e7e1db49f9d0bde07',
    'libxkbcommon-1.13.2-upstream_fix-1.patch': 'aba273b7ce6ef1ce8c17491f81aadce6',
    'alsa-ucm-conf-1.2.16.1.tar.bz2': 'ecf54bb25d1719e5788c94774ec8ce44',
    'libcanberra-0.30-wayland-1.patch': '63b8aa3272610d39c3114ffee292f1bc',
    'polkit-gnome-0.105-consolidated_fixes-1.patch': '83e8d2ee60fd4fa963f379f01a263bfd',
    'cyrus-sasl-2.1.28-gcc15_fixes-1.patch': 'da0738b361948fd1a0e54cbfb0feb807',
    'openldap-2.7.0-consolidated-1.patch': '587586dc8241c2469fd88f8d8da15641',
    'cdparanoia-III-10.2-gcc_fixes-1.patch': '4d6a164f760b59c2f0d82d0997dbdce1',
    'libsoup-3.6.6-upstream_fixes-1.patch': 'eaf8f3e766363dc4f1d9396ff4f3323f',
    'libvpx-1.16.0-security_fix-1.patch': 'eebee0a95e077264e7a1f7b1afb024fd',
    'lua-5.4.8-shared_library-1.patch': 'dd9bafa25310f188f711b2670275e0cc',
    'libcdio-paranoia-10.2+2.0.2.tar.bz2': '02af739e2f0c33cb4fd9480bab690548',
}
# Files gone from the address their page gives: xscreensaver's site keeps only its newest version,
# and libaio's file is gone from releases.pagure.org (both 404 on 2026-11-29). The book, "Getting
# the Source Packages": the BLFS package servers (its download page lists ftp.osuosl.org/pub/blfs)
# "have all the sources of the exact versions of the packages used in BLFS. If you can't find the
# BLFS package you need at the listed addresses, get it from these sites." The MD5 sum checked is
# still the book's.
MOVED = {
    'xscreensaver-6.15.tar.gz': 'https://ftp.osuosl.org/pub/blfs/conglomeration/xscreensaver/xscreensaver-6.15.tar.gz',
    'libaio-0.3.113.tar.gz': 'https://ftp.osuosl.org/pub/blfs/conglomeration/libaio/libaio-0.3.113.tar.gz',
}
# The same server, for any file that cannot be got at the address on its page now and then: a
# server that does not answer, or answers with a page of its own instead of the file (on 2026-11-30
# invisible-mirror.net sent GitHub's machine 7 KB instead of xterm and luit). The book asks to try
# the developer's site first ("Please try there first"): the sources step does, and takes the file
# from here only if that fails. Here the files of BLFS 13.1 lie in folders by their first letter.
MIRROR = 'https://ftp.osuosl.org/pub/blfs/13.1'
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
    # stage 4
    ('rust', 3): 'only for the test suite, which is not run',
    ('rust', 4): 'the test suite, which is not run',
    ('rust', 5): 'results of the test suite, which is not run',
    ('git', 1): 'html documentation, needs asciidoc',
    ('git', 2): 'man pages, need asciidoc and xmlto',
    ('git', 4): 'installs the man pages of block 2, which are not made',
    ('git', 5): 'installs the html documentation of block 1, which is not made',
    ('git', 6): 'man pages downloaded separately, optional',
    ('git', 7): 'html documentation downloaded separately, optional',
    ('git', 8): 'sorts the html documentation, which is not installed',
    # stage 5
    ('pango', 1): 'man pages, optional',
    ('pango', 2): 'API documentation, needs Gi-DocGen',
    ('gsettings-desktop-schemas', 2): 'only for a DESTDIR install',
    ('bubblewrap', 1): 'only for the test suite, which is not run',
    ('nasm', 0): 'documentation downloaded separately, optional',
    ('nasm', 3): 'installs the documentation of block 0, which is not unpacked',
    ('brotli', 2): 'the Python 3 bindings, optional ("if desired")',
    ('brotli', 3): 'installs the Python 3 bindings of block 2, which are not built',
    ('gdk-pixbuf', 1): 'API documentation, needs Gi-DocGen',
    ('gdk-pixbuf', 3): 'only for a DESTDIR install',
    ('librsvg', 2): 'the test suite, which is not run',
    ('glycin', 0): 'only if Xorg is installed into /opt; here it is in /usr',
    ('glycin', 3): 'documentation, needs Gi-DocGen',
    ('gtk3', 2): 'only for a DESTDIR install',
    ('gtk3', 3): 'only for a DESTDIR install',
    ('gtk3', 4): 'example: one user\'s own settings of theme, icons and font',
    ('gtk3', 5): 'optional: scroll bar buttons for one user ("if this functionality is desired")',
    ('alsa-lib', 1): 'API documentation, needs Doxygen',
    ('alsa-lib', 3): 'installs the API documentation of block 1, which is not made',
    ('gstreamer10', 1): 'removes a previous version; gstreamer was not installed before',
    ('libnotify', 1): 'API documentation, needs Gi-DocGen',
    ('xfce4-notifyd', 2): 'a test in a running desktop; the test of Xfce does it (scripts/lfs-boot-test.py --xfce)',
    ('libusb', 1): 'API documentation, needs Doxygen',
    ('libusb', 3): 'installs the API documentation of block 1, which is not made',
    ('accountsservice', 0): 'fixes a test, and the test suite is not run',
    ('xfce4-session', 3): 'starting Xfce: done by user lfs, not by the build; the test types these '
                          'commands on the screen (scripts/lfs-boot-test.py --xfce)',
    ('xfce4-session', 4): 'optional: keeping the messages of the session in a file',
    ('fmt', 1): 'the test suite, which is not run',
    ('vte', 1): 'API documentation, needs Gi-DocGen',
    ('json-c', 1): 'documentation, needs Doxygen',
    ('json-c', 3): 'installs the documentation of block 1, which is not made',
    ('libassuan', 1): 'documentation in more formats, needs texlive',
    ('libassuan', 3): 'installs the documentation of block 1, which is not made',
    ('cyrus-sasl', 4): 'the saslauthd daemon at startup: only "If you need to run the saslauthd daemon"',
    ('gnupg2', 1): 'PDF documentation, needs texlive',
    ('gnupg2', 3): 'installs the PDF of block 1, which is not made',
    ('pygobject3', 0): 'removes two tests, and the test suite is not run',
    ('svt-av1', 1): 'the test suite, which is not run',
    ('vulkan-loader', 1): 'the test suite, which is not run',
    ('gtk4', 1): 'API documentation, needs Gi-DocGen',
    ('gtk4', 2): 'the test suite, which is not run',
    ('gtk4', 4): 'example: one user\'s own settings of theme, icons and font',
    ('which', 2): 'the other choice: a script instead of the package, "for those who don\'t want to install the package"',
    ('libvpx', 0): 'only when upgrading from a previous version; libvpx was not installed before',
    ('libsndfile', 2): 'only when running the test suite, which is not run',
    ('fuse3', 1): 'rebuilds the API documentation, needs Doxygen; the package includes it',
    ('fuse3', 2): 'the test suite, which is not run',
    ('json-glib', 2): 'API documentation, needs Gi-DocGen',
    ('libical', 1): 'API documentation, needs Doxygen and GTK-Doc',
    ('libical', 2): 'the test suite, which is not run',
    ('libical', 4): 'installs the API documentation of block 1, which is not made',
    ('bluez', 3): 'documentation, optional ("If desired")',
    ('bluez', 4): 'optional configuration file ("You can optionally install")',
    ('bluez', 5): 'optional configuration file ("You can optionally install")',
    ('bluez', 6): 'the Bluetooth daemon at boot: BlueZ is here a build dependency of PipeWire, and the machine '
                  'has no Bluetooth (KERNEL_SKIP)',
    ('bluez', 7): 'the obexd daemon for Bluetooth programs: BlueZ is here a build dependency of PipeWire',
    ('v4l-utils', 0): 'only if both LLVM and libbpf are installed; libbpf is not ("not in BLFS")',
    ('v4l-utils', 3): 'optional contrib programs ("If you also wish")',
    ('xdg-desktop-portal', 1): 'the test suite, which is not run',
    ('libsecret', 1): 'API documentation, needs Gi-DocGen',
    ('gcr', 0): 'only "for building without OpenSSH installed"; stage 1 installed OpenSSH',
    ('gcr', 2): 'API documentation, needs Gi-DocGen',
    ('gcr4', 1): 'API documentation, needs Gi-DocGen',
    ('libcdio', 0): 'only "If you are building on an i686 system"; this one is x86_64',
    ('libaio', 1): 'fixes the test suite, which is not run (and only on i686)',
    ('lvm2', 1): 'installs a minimal set of tools for the test suite, which is not run',
    ('lvm2', 2): 'for the test suite, which is not run',
    ('lvm2', 3): 'the test suite, which is not run',
    ('lvm2', 4): 'switches for the test suite, which is not run (a part of a command, not a command)',
    ('popt', 1): 'API documentation, needs Doxygen',
    ('popt', 3): 'installs the API documentation of block 1, which is not made',
    ('keyutils', 2): 'the test suite, which is not run',
    ('vcs_versioning', 2): 'the test suite, which is not run',
    ('setuptools_scm', 2): 'the test suite, which is not run',
    ('poetry-core', 2): 'the test suite, which is not run',
    ('tomlkit', 2): 'the test suite, which is not run',
    ('pygments', 2): 'the test suite, which is not run',
    ('gvfs', 2): 'only for a DESTDIR install',
    ('openldap', 2): 'the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones"',
    ('openldap', 3): 'the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones"',
    ('openldap', 4): 'the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones"',
    ('openldap', 5): 'the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones"',
    ('openldap', 6): 'the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones"',
    ('openldap', 7): 'the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones"',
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
    # GTK 4 is not built (WAIVED): the switches the pages give for that.
    ('libnotify', 0): ('            -D man=false        \\\n',
                       '            -D man=false        \\\n            -D tests=false      \\\n',
                       'adds -D tests=false; the book: "Use this option if you have not installed the recommended '
                       'dependency GTK-4.22.4"'),
    ('vte', 0): ('--buildtype=release ..', '--buildtype=release -D gtk4=false ..',
                 'adds -D gtk4=false; the book: "Add this switch if you do not want to build the GTK-4 version of VTE"'),
}
# Mesa again in stage 6 (AGAIN): the choices of stage 3, but now with one Vulkan driver. The page:
# "You should probably add the swrast option as a backup driver unless you don't need Vulkan at all".
# A key with a stage number counts in that stage instead of the one without.
CHANGE[('mesa', 2, 6)] = CHANGE[('mesa', 2)][:2] + [
    ('-D vulkan-drivers=auto ', '-D vulkan-drivers=swrast ',
     'only swrast, "for using the CPU for 3D rasterization ... it should be only used if the GPU is not '
     'supported by other drivers": QEMU\'s standard VGA card has no 3D driver'),
]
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
    ('curl', 'nghttp2'): 'stage 1 only: the book says it is "required to use the system cURL in Rustc"; '
                         'Rust comes in stage 4, which builds cURL again first, with nghttp2 from stage 3',
    # Mesa's recommended list says what each one is for. Only llvmpipe is built (CHANGE above),
    # and LLVM, "required for the llvmpipe ... drivers", is built; make-ca came in stage 1.
    ('mesa', 'glslang'): 'stage 3: the book: "required for Vulkan support"; no Vulkan drivers then. '
                         'Stage 6 builds Glslang, and then Mesa again with one',
    ('mesa', 'libva'): 'the book: "VA-API support for some gallium drivers"; llvmpipe is not one of them',
    ('mesa', 'wayland-protocols'): 'the book: "required for Plasma, GNOME"; only x11 is built',
    ('mesa', 'spirv-llvm-translator'): 'the book: "required for the Intel iris gallium driver"; not built',
    ('mesa', 'vulkan-loader'): 'the book: "required for the zink gallium driver"; not built',
    ('mesa', 'cbindgen'): 'the book: "required for the Nouveau Vulkan driver"; not built',
    ('mesa', 'rust-bindgen'): 'the book: "required for the Nouveau Vulkan driver"; not built',
    # stage 5: where the book gives a choice, the one for Xfce, or else the first one
    ('libaom', 'yasm'): 'the book: "yasm-1.3.0 (or NASM-3.02)"; NASM is built before it',
    ('libjpeg', 'yasm'): 'the book: "NASM-3.02 or yasm-1.3.0"; NASM is built before it',
    ('adwaita-icon-theme', 'gtk4'): 'the book: "GTK-3.24.52 or GTK-4.22.4"; GTK 3 is built',
    ('vte', 'gtk4'): 'the book: "at least one GTK version is required"; GTK 3 is built (and -D gtk4=false, CHANGE)',
    ('libnotify', 'notification-daemon'): 'the book: "at least one of" three daemons; xfce4-notifyd is built',
    ('libnotify', 'lxqt-notificationd'): 'the book: "at least one of" three daemons; xfce4-notifyd is built',
    ('libnotify', 'gtk4'): 'the book: "required for tests"; the tests are not run (and -D tests=false, CHANGE)',
    ('xfce4-settings', 'lxde-icon-theme'): 'the book: "gnome-icon-theme-3.12.0 or lxde-icon-theme-0.5.1"; '
                                           'gnome-icon-theme is built',
    ('graphviz', 'gegl'): 'not a dependency of graphviz: the book says its PNG output "is required for '
                          'building gegl"',
    # stage 6
    ('xdg-desktop-portal', 'xdg-desktop-portal-wlr'): 'the book: a backend "such as" four of them "and/or"; '
                                                      'xdg-desktop-portal-gtk, "using GTK", is built (AT_RUNTIME)',
    ('xdg-desktop-portal', 'xdg-desktop-portal-gnome'): 'the book: a backend "such as" four of them "and/or"; '
                                                        'xdg-desktop-portal-gtk, "using GTK", is built (AT_RUNTIME)',
    ('xdg-desktop-portal', 'xdg-desktop-portal-lxqt'): 'the book: a backend "such as" four of them "and/or"; '
                                                       'xdg-desktop-portal-gtk, "using GTK", is built (AT_RUNTIME)',
    ('libvpx', 'yasm'): 'the book: "yasm-1.3.0 or NASM-3.02"; NASM is built (stage 5)',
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
    # The second list is the first one and CUSE, "for running the tests".
    'fuse3': ['FUSE_FS'],
    # All but Twofish, which is marked "# For tests:".
    'cryptsetup': ['MD', 'BLK_DEV_DM', 'DM_CRYPT', 'CRYPTO', 'CRYPTO_AES', 'CRYPTO_XTS', 'CRYPTO_SHA256',
                   'CRYPTO_USER_API_SKCIPHER'],
}
# Pages whose kernel options this system does not need, and why.
KERNEL_SKIP = {
    'keyutils': '"If running the test suite, some tests needs the following kernel features"; the tests are not run',
    'bluez': '"If you are building this package to use bluetooth devices (rather than as a build dependency)": '
             'here it is a build dependency of PipeWire, and the machine has no Bluetooth',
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
        changes = CHANGE.get((sid, i, stage), CHANGE.get(key, []))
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
    for (page, dep), why in ERRATA_DEPS.items():
        if page == sec['id']:
            lines.append(f'# The book\'s errata: required: {dep}, {why}')
    return '\n'.join(lines) + '\n'


def check_deps(pages, earlier):
    """Required and recommended dependencies must be built before the page: in an earlier
    stage or earlier in this one."""
    in_plan = [sid for sid, _ in pages]
    problems = []
    for n, (sid, _) in enumerate(pages):
        deps = by_id[sid].get('deps', {})
        for kind in ('required', 'recommended'):
            ids = deps.get(kind, {}).get('ids', [])
            if kind == 'required':
                ids = ids + [dep for page, dep in ERRATA_DEPS if page == sid]
            for dep in ids:
                if dep in earlier or dep in in_plan[:n]:
                    continue
                if dep in in_plan and (dep in deps.get(kind, {}).get('runtime', []) or (sid, dep) in AT_RUNTIME):
                    continue  # needed only when the program runs: built later in this stage
                if CIRCULAR.get(sid) == dep and dep in in_plan[n:] and \
                        sid in in_plan[in_plan.index(dep, n) + 1:]:
                    continue  # the book: built first without it, and again after it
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
    lines = '\n'.join(f'{d["md5"]}  {d["file"]}  {MOVED.get(d["file"], d["url"])}' for d in dls)
    moved = ''.join(f'# {d["file"]} is gone from the address on its page:\n#   {d["url"]}\n'
                    f'# It comes from the BLFS package server instead, as the book says (MOVED in gen_blfs.py).\n'
                    for d in dls if d['file'] in MOVED)
    if where == 'root':
        intro = f'''# BLFS sources of this stage go to {SRC} inside the LFS system. Each file is checked
# against the MD5 sum the book gives on its page.'''
        path = f'$LFS{SRC}'
    else:
        intro = f'''# BLFS sources of this stage go to {SRC}. The LFS system downloads them itself, with the
# wget it got in stage 1, and checks each file against the MD5 sum the book gives on its page.'''
        path = SRC
    add('sources', where, None, f'''{intro}
# A file that does not come from the address on its page, or comes with another MD5 sum, is taken
# from the BLFS package server, as the book says (MIRROR in gen_blfs.py). A file already here is
# kept only if its MD5 sum is right.
{moved}mkdir -pv {path}
cd {path}
cat > md5sums.stage{n} << "EOF"
{lines}
EOF
mirror={MIRROR}
missing=
while read -r md5 file url; do
  if [ -e "$file" ] && echo "$md5  $file" | md5sum -c --status; then continue; fi
  first=${{file:0:1}}
  for from in "$url" "$mirror/${{first,,}}/$file"; do
    rm -f "$file.part"
    if wget -nv -O "$file.part" "$from" && echo "$md5  $file.part" | md5sum -c --status; then
      mv -v "$file.part" "$file"
      continue 2
    fi
    size=$(stat -c %s "$file.part" 2>/dev/null || echo 0)
    title=$(grep -aom1 '<title>[^<]*' "$file.part" 2>/dev/null | cut -c8- || true)
    echo "not the file the book means: $from ($size bytes${{title:+, a page titled \\"$title\\"}})"
  done
  rm -f "$file.part" "$file"
  missing="$missing $file"
done < md5sums.stage{n}
[ -z "$missing" ] || {{ echo "could not get:$missing"; exit 1; }}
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


def kernel_check_step(sids, intro):
    """The pages sids ask for kernel options "if needed". When the kernel that runs has them
    all, it is not built again: this step proves that, from its configuration in /boot."""
    rows = [r.rstrip('\n').split('\t') for r in open(os.path.join(ROOT, 'build', 'plan.tsv'))]
    name = [r for r in rows if r[0].endswith('-ch10-kernel')][0][0]
    text = open(os.path.join(ROOT, 'build', 'steps', name + '.sh'), encoding='utf-8').read()
    config = [f for f in re.findall(r'^cp -iv \S+ (/boot/\S+)$', text, re.M) if '/config-' in f]
    if len(config) != 1:
        sys.exit(f'expected one configuration file copied to /boot, found {config}')
    on, off = [], []
    for sid in sids:
        o_on, o_off = kernel_options(sid)
        on += [o for o in o_on + KERNEL_ALSO.get(sid, []) if o not in on]
        off += [o for o in o_off if o not in off]
    body = intro + f'''bad=0
for o in {' '.join(on)}; do grep -Eq "^CONFIG_$o=(y|m)$" {config[0]} || {{ echo "NOT ENABLED: $o"; bad=1; }}; done
''' + (f'for o in {" ".join(off)}; do ! grep -Eq "^CONFIG_$o=(y|m)$" {config[0]} || {{ echo "NOT DISABLED: $o"; bad=1; }}; done\n' if off else '') + f'''[ "$bad" = 0 ]
grep -E "^CONFIG_({'|'.join(on)})=" {config[0]}
'''
    add('kernel-check', 'system', None, body)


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


def stage_downloads(pages):
    """The sources of a stage with their MD5 sums, and the tarball of each page's step."""
    dls, tarballs = [], {}
    for sid, _ in pages:
        if sid in tarballs:
            continue  # a page built twice (CIRCULAR): its files are on the list already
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
            dls.append(d)
    unused = set(OWN_MD5) - {file for files in EXTRA.values() for file in files}
    if unused:
        sys.exit(f'OWN_MD5 has files nothing downloads: {unused}')
    return dls, tarballs


def stage3():
    earlier = [sid for sid, _ in STAGE1 + STAGE2] + [PROFILE[0]]
    check_deps(STAGE3, earlier)
    dls, tarballs = stage_downloads(STAGE3)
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


def stage4():
    earlier = [sid for sid, _ in STAGE1 + STAGE2 + STAGE3] + [PROFILE[0]]
    check_deps(STAGE4, earlier)
    if any(by_id[sid].get('kernel') for sid, _ in STAGE4):
        sys.exit('a page of stage 4 wants kernel options: add a kernel step')
    dls, tarballs = stage_downloads(STAGE4)
    sources_step(4, 'system', dls)
    for sid, wanted in STAGE4:
        add(sid, 'system', tarballs[sid], header(by_id[sid]) + render(sid, wanted))


def stage5():
    earlier = [sid for sid, _ in STAGE1 + STAGE2 + STAGE3 + STAGE4] + [PROFILE[0]]
    check_deps(STAGE5, earlier)
    sids = [sid for sid, _ in STAGE5]
    for sid in sids:
        if sids.count(sid) > 1 and sid not in CIRCULAR:
            sys.exit(f'{sid} is in stage 5 twice, and not in CIRCULAR')
    dls, tarballs = stage_downloads(STAGE5)
    sources_step(5, 'system', dls)
    kernel = [sid for sid in dict.fromkeys(sids) if by_id[sid].get('kernel')]
    kernel_check_step(kernel, f'''# The pages {', '.join(f'"{s}"' for s in kernel)} ask for kernel options, "if needed".
# The kernel of stage 3 has them all already, so it is not built again: this step proves it.
''')
    seen = {}
    for sid, wanted in STAGE5:
        seen[sid] = seen.get(sid, 0) + 1
        note = ''
        if sid in CIRCULAR:
            note = (f'# The first of two builds: without {CIRCULAR[sid]}, which comes later (CIRCULAR in gen_blfs.py).\n'
                    if seen[sid] == 1 else
                    f'# The second build: now with {CIRCULAR[sid]} (CIRCULAR in gen_blfs.py).\n')
        add(sid, 'system', tarballs[sid], header(by_id[sid]) + note + render(sid, wanted))


def stage6():
    earlier = [sid for sid, _ in STAGE1 + STAGE2 + STAGE3 + STAGE4 + STAGE5] + [PROFILE[0]]
    check_deps(STAGE6, earlier)
    sids = [sid for sid, _ in STAGE6]
    for sid in sids:
        if sids.count(sid) > 1:
            sys.exit(f'{sid} is in stage 6 twice')
        if sid in earlier and sid not in AGAIN:
            sys.exit(f'{sid} was built in an earlier stage: add it to AGAIN, with the reason')
    for sid in KERNEL_SKIP:
        if not by_id[sid].get('kernel'):
            sys.exit(f'KERNEL_SKIP: the page {sid} asks for no kernel options')
    dls, tarballs = stage_downloads(STAGE6)
    sources_step(6, 'system', dls)

    def kernel_pages(pages):
        return [sid for sid, _ in pages if by_id[sid].get('kernel') and sid not in KERNEL_SKIP]
    # The new kernel starts from LFS's configuration again: the options of stages 2, 3 and 5 go in once more.
    new = [sid for sid in kernel_pages(STAGE6) if sid not in AGAIN]
    ksids = list(dict.fromkeys(['iptables'] + kernel_pages(STAGE3) + kernel_pages(STAGE5) + new))
    tarball, body = kernel_step(ksids, '.before-volman', 'prove the options of these pages took effect',
                                f'''# Stage 6, the kernel: LFS 13.1 chapter 10.3 "Linux-{{version}}" once more, with the same commands
# as when LFS was built (build/steps/{{name}}.sh), plus the options of the pages of stages 2, 3 and 5,
# as the kernel that runs now has them, and of the pages {', '.join(f'"{s}"' for s in new)}.
# Not of {' and '.join(f'"{s}"' for s in KERNEL_SKIP)} (KERNEL_SKIP in gen_blfs.py).
# The system runs the new kernel after the next boot.
''')
    add('kernel', 'system', tarball, body)
    for sid, wanted in STAGE6:
        note = f'# Built again (AGAIN in gen_blfs.py): {AGAIN[sid]}.\n' if sid in AGAIN else ''
        add(sid, 'system', tarballs[sid], header(by_id[sid]) + note + render(sid, wanted))


for file in MOVED:
    if not any(d['file'] == file for sec in secs for d in sec.get('downloads', [])):
        sys.exit(f'MOVED: no page downloads {file}')

if stage == 1:
    stage1()
elif stage == 2:
    stage2()
elif stage == 3:
    stage3()
elif stage == 4:
    stage4()
elif stage == 5:
    stage5()
elif stage == 6:
    stage6()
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
    if re.search(r'^\s*(make( -k| -j\S+)* (check|test|tests)\b|ninja test)', live, re.M) and \
            name.split('-', 1)[1] not in TESTS_RUN:
        problems.append(f'{name}: test command left')
if problems:
    sys.exit('\n'.join(problems))
print(len(plan), 'steps,', len(downloads), 'downloads')
