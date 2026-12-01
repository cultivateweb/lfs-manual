#!/usr/bin/env python3
"""Turn chosen pages of the BLFS 13.1-systemd book into resumable build plans, one per stage.

Usage:
  python3 -I scripts/gen_blfs.py 1 blfs/book.json blfs/build
  python3 -I scripts/gen_blfs.py 2 blfs/book.json blfs/build2
  python3 -I scripts/gen_blfs.py 3 blfs/book.json blfs/build3
  python3 -I scripts/gen_blfs.py 4 blfs/book.json blfs/build4
  python3 -I scripts/gen_blfs.py 5 blfs/book.json blfs/build5
  python3 -I scripts/gen_blfs.py 6 blfs/book.json blfs/build6
  python3 -I scripts/gen_blfs.py 7 blfs/book.json blfs/build7
  python3 -I scripts/gen_blfs.py 8 blfs/book.json blfs/build8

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

Stages 7 and 8 are GNOME, built inside the LFS system. The goal is the book's chapter "GNOME
Libraries and Desktop": "The objective of this section is to build a GNOME desktop", which GDM,
"a login prompt for GNOME", starts; and from "GNOME Applications" the terminal gnome-terminal,
which needs Nautilus. Stage 7 is what the GNOME packages require and recommend from the other
chapters: 85 pages, among them WebKitGTK, Samba, CUPS and NetworkManager. Mesa is built
again first, now with Wayland, which GNOME runs on. The kernel is built again too, with the
options of stage 7 and of stage 8's Localsearch: the system boots between the two stages, and
from then on NetworkManager configures the network instead of systemd-networkd. Stage 8 is the
packages of "GNOME Libraries and Desktop" in the order given there, with libportal and ibus from
other chapters just before the packages that need them, then GDM and gnome-terminal.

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
STAGE7 = [
    # Mesa again, now with Wayland, which GNOME runs on (AGAIN).
    ('mesa', [1, 2, 4]),
    # libadwaita, the widgets of the GNOME programs, and what it needs: AppStream, with the
    # translation tool itstool, and sassc for its styles.
    ('lxml', [0, 1]),
    ('itstool', [0, 1, 2]),
    ('libfyaml', [0, 1]),
    ('libxmlb', [0, 1]),
    ('docbook-xsl-ns', [0, 1, 2]),
    ('appstream', [0, 1, 2]),
    ('sassc', [0, 1, 2, 3]),
    ('libadwaita1', [0, 2]),
    # SpiderMonkey, the JavaScript engine of Gjs, which GNOME Shell requires.
    ('cbindgen', [0, 1]),
    ('spidermonkey', [0, 1, 2, 5, 6, 7]),
    # WebKitGTK, which the help viewer Yelp requires, and what it requires and recommends.
    ('tiff', [0, 1]),
    ('sdl3', [0, 1, 2]),
    ('sdl2', [0, 1]),
    ('libwebp', [0, 1]),
    ('openjpeg2', [0, 2]),
    ('ruby', [0, 2]),
    ('unifdef', [0, 1, 2, 3]),
    ('aspell', [0, 1, 2, 3, 4, 5]),
    ('enchant', [0, 1]),
    ('dav1d', [0, 1]),
    ('libavif', [0, 2]),
    ('xdg-dbus-proxy', [0, 1]),
    ('webkitgtk', [0, 1, 2, 3]),
    # Protocol Buffers, for libshumate; NSS, which Evolution Data Server requires.
    ('abseil-cpp', [0, 1]),
    ('protobuf', [0, 1]),
    ('protobuf-c', [0, 1, 2]),
    ('nspr', [0, 1]),
    ('nss', [0, 1, 2]),
    # What the file indexer Localsearch recommends for reading what is inside the files.
    ('inih', [0, 1]),
    ('exiv2', [0, 1]),
    ('boost', [0, 1, 3]),
    ('exempi', [1, 2]),
    ('libass', [0, 1]),
    ('fdk-aac', [0, 1]),
    ('x264', [0, 1]),
    ('ffmpeg', [0, 1, 4]),
    ('libexif', [0, 1]),
    ('libgxps', [0, 1]),
    ('gpgme', [0, 2]),
    ('gpgmepp', [0, 1]),
    ('poppler', [0, 1]),
    # What the file manager Nautilus, DConf and the terminal need.
    ('libhandy1', [0, 1]),
    ('blueprint-compiler', [0, 1]),
    ('glycin-gtk4', [0, 2]),
    ('libcloudproviders', [0, 1]),
    # What GNOME Settings Daemon needs: modems, location, drawing tablets and colour.
    ('libmbim', [0, 1]),
    ('libqmi', [0, 1]),
    ('ModemManager', [0, 1]),
    ('geoclue2', [0, 1]),
    ('libwacom', [0, 2]),
    ('libgusb', [0, 3]),
    ('colord', [0, 1, 3]),
    # Printing: CUPS, and the filters it needs once installed ("Required (Postinstall)", AT_RUNTIME).
    ('xmlto', [0, 1]),
    ('lynx', [0, 1, 2, 3, 4]),
    ('xdg-utils', [0, 1]),
    ('cups', [0, 1, 4, 5, 6, 7, 8, 9, 10]),
    ('gs', [0, 1, 3, 5]),
    ('freeglut', [0, 1]),
    ('mupdf', [0, 1]),
    ('pdfio', [0, 1]),
    ('qpdf', [0, 1]),
    ('libcupsfilters', [0, 1]),
    ('libppd', [0, 1]),
    ('cups-filters', [0, 1, 2, 3]),
    # NetworkManager, which GNOME Shell recommends. After the next boot it configures the network
    # instead of systemd-networkd (BEFORE).
    ('libndp', [0, 1]),
    ('slang', [0, 1]),
    ('newt', [0, 1]),
    ('NetworkManager', [0, 1, 2, 5, 6, 8, 9]),
    ('libnma', [0, 1]),
    # The rest of what GNOME Control Center requires and recommends.
    ('colord-gtk', [0, 2]),
    ('cracklib', [0, 1, 2]),
    ('libpwquality', [0, 1]),
    ('mitkrb', [0, 1, 2, 3, 4]),
    ('perl-parse-yapp', [0, 1]),
    ('rpcsvc-proto', [0, 1]),
    ('jansson', [0, 1]),
    ('samba', [0, 1, 2, 4]),
    ('bolt', [0, 1]),
    # What Mutter, GNOME's compositor, needs, and power-profiles-daemon, which GNOME Shell recommends.
    ('libei', [0, 2]),
    ('xwayland', [0, 3]),
    ('power-profiles-daemon', [0, 1, 2]),
    # What newt and NetworkManager recommend at runtime: the console mouse, and WPA Supplicant.
    ('gpm', [0, 2, 4]),
    ('libnl', [0, 1]),
    ('wpa_supplicant', [0, 1, 2, 3, 4, 5]),
]
STAGE8 = [
    # The chapter "GNOME Libraries and Desktop" in its order, without the pages built before (Gcr,
    # gsettings-desktop-schemas, libsecret, VTE, gnome-desktop, Gvfs, GNOME Keyring). gexiv2 comes
    # before Localsearch, which recommends it.
    ('librest', [0, 2]),
    ('totem-pl-parser', [0, 1]),
    ('yelp-xsl', [0, 1]),
    ('geocode-glib', [0, 1]),
    ('gjs', [0, 1]),
    ('gnome-autoar', [0, 1]),
    ('gnome-menus', [0, 1]),
    ('gnome-online-accounts', [0, 2]),
    ('libgee', [0, 1]),
    ('libgtop', [0, 1]),
    ('gweather-locations', [0, 1]),
    ('libgweather', [0, 2]),
    ('libpeas', [0, 2]),
    ('libshumate', [0, 2]),
    ('evolution-data-server', [0, 1]),
    ('tinysparql', [1, 2, 4]),
    ('gexiv2', [0, 2]),
    ('localsearch', [2, 4]),
    ('gsound', [0, 1]),
    ('xdg-desktop-portal-gnome', [0, 1]),
    ('dconf', [0, 1]),
    ('gnome-backgrounds', [0, 1]),
    # Required by Nautilus, from the chapter "General Libraries".
    ('libportal', [1, 2, 4]),
    ('nautilus', [1, 3]),
    ('gnome-bluetooth', [0, 1]),
    ('gnome-settings-daemon', [0, 1]),
    ('tecla', [0, 1]),
    # Required by GNOME Shell, recommended by GNOME Control Center: the input methods, from the
    # chapter "General Utilities".
    ('ibus', [0, 1, 2, 3, 4, 5]),
    ('gnome-control-center', [0, 1]),
    ('mutter', [0, 1, 3]),
    ('gnome-shell', [0, 1, 3]),
    ('gnome-shell-extensions', [0, 1]),
    ('gnome-session', [0, 1]),
    ('gnome-tweaks', [0, 1]),
    ('gnome-user-docs', [0, 1]),
    ('yelp', [0, 1, 2]),
    # GDM, "a login prompt for GNOME", which GNOME Shell needs at runtime; it starts GNOME.
    ('gdm', [0, 1, 2, 3, 4]),
    # A terminal, from the chapter "GNOME Applications".
    ('gnome-terminal', [0, 1, 2]),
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
    ('cups', 'cups-filters'): '"Required (Postinstall)"',
}
# Pages built in an earlier stage and again in a later one: (page, stage) and why.
AGAIN = {
    ('mesa', 6): 'the page Vulkan-Loader: "If this package is being installed on a system where Mesa has already '
                 'been installed previously, please rebuild Mesa-26.1.7 after this package to install Vulkan graphics drivers"',
    ('mesa', 7): 'GNOME is built now. Stages 3 and 6 built Mesa for x11 only, as its page says: "in BLFS currently '
                 'only Gnome and KDE can use wayland. If you are not going to use one of those desktop environments '
                 'then you probably only want x11". Now it gets the book\'s -D platforms=x11,wayland',
}
# Pages built twice, with the dependency built in between. gdk-pixbuf recommends glycin:
# "circular: build gdk-pixbuf without glycin first, then build glycin with all its recommended
# dependencies, and rebuild gdk-pixbuf again".
CIRCULAR = {'gdk-pixbuf': 'glycin'}
# Pages whose build chain itself runs the tests. The Perl modules: "This module uses the
# standard build and installation instructions", which are "perl Makefile.PL && make && make test".
TESTS_RUN = ('perl-class-inspector', 'perl-file-sharedir-install', 'perl-file-sharedir',
             'perl-xml-parser', 'perl-xml-simple', 'perl-parse-yapp')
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
    'itstool': ['itstool-2.0.7-lxml-1.patch'],
    'docbook-xsl-ns': ['docbook-xsl-1.79.2-stack_fix-1.patch'],
    'sassc': ['libsass-3.6.6.tar.gz'],
    'spidermonkey': ['spidermonkey-140.14.0-python_3.14_fixes-1.patch'],
    'sdl3': ['SDL3-3.4.14-upstream_fixes-1.patch'],
    'protobuf-c': ['protobuf-c-1.5.2-protobuf34_fix-1.patch'],
    'nss': ['nss-standalone-1.patch'],
    'ffmpeg': ['ffmpeg-9.0.1-chromium_method-1.patch'],
    'cups-filters': ['cups-filters-2.0.1-security_fix-1.patch'],
    'cracklib': ['cracklib-words-2.10.3.xz'],
    'mitkrb': ['mitkrb-1.22.2-upstream_fix-1.patch', 'mitkrb-1.22.2-security_fix-1.patch',
               'mitkrb-1.22.2-openssl_4_fixes-1.patch'],
    'gpm': ['gpm-1.20.7-consolidated-1.patch', 'gpm-1.20.7-gcc15_fixes-1.patch'],
    'libportal': ['libportal-0.9.1-qt6.9_fixes-1.patch'],
}
# Files the book names in "Additional Downloads" as plain text, not as a link, so the extractor
# does not take them. It gives no MD5 sum for them either; computed from the official files on
# 2026-11-30. Aspell: "You'll need to download at least one dictionary. The English dictionary is
# given as an example below."
UNLINKED = {
    'aspell': [{'url': 'https://ftpmirror.gnu.org/aspell/dict/en/aspell6-en-2020.12.07-0.tar.bz2',
                'md5': '5968764e9c3691c30e656a6df751249f', 'file': 'aspell6-en-2020.12.07-0.tar.bz2'}],
    'ibus': [{'url': 'https://www.unicode.org/Public/17.0.0/ucd/UCD.zip',
              'md5': 'aa35d214bbc24b3b8d07b96bb9db7dca', 'file': 'UCD.zip'}],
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
    # computed on 2026-11-30
    'itstool-2.0.7-lxml-1.patch': '34e3b6b1c50f12b0c8cc2a2ddf2f35c0',
    'docbook-xsl-1.79.2-stack_fix-1.patch': '8457bd6ee6b06fbc6dc540e1b096f766',
    'spidermonkey-140.14.0-python_3.14_fixes-1.patch': '92417e79a74fdb6c4da4a772286b55ab',
    'SDL3-3.4.14-upstream_fixes-1.patch': 'e5b935183c39a7e346bcfe6553b29b12',
    'protobuf-c-1.5.2-protobuf34_fix-1.patch': 'a517a5fd7b3ebf5cea7d3528ca7462a8',
    'nss-standalone-1.patch': 'f8a7ce473bd61792ef182cf0fb2d359a',
    'ffmpeg-9.0.1-chromium_method-1.patch': 'e1972cc809fe72a8b8a711c8896ffa41',
    'cups-filters-2.0.1-security_fix-1.patch': 'fcf57b9d57531347d7b5f35c92348ab2',
    'mitkrb-1.22.2-upstream_fix-1.patch': '53ebe03fd1c1f47b86378d9f70567f6f',
    'mitkrb-1.22.2-security_fix-1.patch': '88a0da655410a42c240c1f645dcbd4c6',
    'mitkrb-1.22.2-openssl_4_fixes-1.patch': '44154a524f299ef609b5d8b57aff1132',
    'gpm-1.20.7-consolidated-1.patch': '7f7d72b794c44c60afc122aca70838e0',
    'gpm-1.20.7-gcc15_fixes-1.patch': 'd9978705320563da2a8353cfbe6825c3',
    'libportal-0.9.1-qt6.9_fixes-1.patch': '71354c0762363408ca4cc0449ef36219',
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
    # stage 7
    ('libadwaita1', 1): 'API documentation, needs Gi-DocGen',
    ('spidermonkey', 3): 'the test suite, which is not run',
    ('spidermonkey', 4): 'the JIT test suite, which is not run',
    ('sdl3', 3): 'builds the tests, which are not run',
    ('sdl2', 2): 'builds the tests, which are not run',
    ('openjpeg2', 1): 'the test suite, which is not run',
    ('ruby', 1): 'the CAPI documents, optional ("Optionally")',
    ('ruby', 3): 'only for Ruby-On-Rails applications after an upgrade of Ruby; there are none',
    ('enchant', 2): 'a test of the installation, by hand',
    ('libavif', 1): 'the test suite, which is not run',
    ('webkitgtk', 4): 'pre-built documentation, optional ("If you need the documentation")',
    ('boost', 2): 'only when a new version is installed over a previous one; Boost was not installed before',
    ('exempi', 0): 'only "If you intend to run the regression tests"; they are not run',
    ('ffmpeg', 2): 'PDF and Postscript documentation, needs texlive',
    ('ffmpeg', 3): 'API documentation, needs Doxygen',
    ('ffmpeg', 5): 'installs the documentation of block 2, which is not made',
    ('ffmpeg', 6): 'installs the documentation of block 3, which is not made',
    ('ffmpeg', 7): 'the test suite FATE, which is not run',
    ('ffmpeg', 8): 'the test suite FATE, which is not run',
    ('ffmpeg', 9): 'the test suite FATE, which is not run',
    ('gpgme', 1): 'the test suite, which is not run',
    ('poppler', 2): 'documentation, optional',
    ('poppler', 3): 'the encoding data, optional: "If you downloaded the additional encoding data package"',
    ('poppler', 4): 'installs the encoding data of block 3, which is not unpacked',
    ('glycin-gtk4', 1): 'documentation, needs Gi-DocGen',
    ('ModemManager', 2): 'the ModemManager daemon at boot: the machine has no modem',
    ('geoclue2', 2): 'optional: finding where the computer is with Google\'s service ("To use Google\'s Geolocation '
                     'Service, an API key must be used"), through the WiFi source; the machine has no WiFi',
    ('libwacom', 1): 'only "If upgrading from a previous version of libwacom"; it was not installed before',
    ('libgusb', 1): 'API documentation, needs Gi-DocGen',
    ('libgusb', 2): 'the test suite, which is not run',
    ('colord', 2): 'man pages, need docbook-xml-5.0, which is not installed',
    ('cups', 2): 'optional: "If you want to add a user to the Cups administrative group"',
    ('cups', 3): 'only "If you didn\'t install xdg-utils"; it is installed just before',
    ('gs', 2): 'the shared library libgs.so, "only used by external programs like asymptote, dvisvgm, and '
               'ImageMagick"; none of them is built',
    ('gs', 4): 'installs the shared library of block 2, which is not made',
    ('gs', 6): 'fonts, optional: "If you wish, you can download additional fonts"',
    ('gs', 7): 'a test in an X11 session, by hand',
    ('NetworkManager', 3): 'pregenerated man pages, optional ("you can install")',
    ('NetworkManager', 4): 'pregenerated HTML documentation, optional ("can also be installed")',
    ('NetworkManager', 7): 'optional: "To prevent NetworkManager from updating the /etc/resolv.conf file"',
    ('NetworkManager', 10): 'optional: NetworkManager-wait-online holds back services that need the network until '
                            'there is a connection, as systemd-networkd-wait-online did before (README, step 124)',
    ('colord-gtk', 1): 'the man page, needs docbook-xml-5.0, which is not installed',
    ('cracklib', 3): 'a test, "If desired"',
    ('cracklib', 4): 'a test of the Python module, "If desired"',
    ('libpwquality', 2): 'optional: checks the strength of new passwords ("To configure the system to use the '
                         'pam_pwquality module"); GNOME needs the library',
    ('samba', 3): 'only "If upgrading from an old version of samba"; it was not installed before',
    ('samba', 5): 'only to print to a printer attached to an SMB client; there is none',
    ('samba', 6): 'the contents of /etc/samba/smb.conf, not a command; the Samba server is not used',
    ('samba', 7): 'the contents of /etc/samba/smb.conf, not a command; the Samba server is not used',
    ('samba', 8): 'more settings of /etc/samba/smb.conf, not a command',
    ('samba', 9): 'the Samba server at boot: it is not used; GNOME needs the libraries',
    ('samba', 10): 'the winbindd daemon at boot: it is not used',
    ('libei', 1): 'the test suite, which is not run',
    ('xwayland', 1): 'for the test suite, which is not run',
    ('xwayland', 2): 'the test suite, which is not run',
    ('xwayland', 4): 'only "If Xorg-Server-21.1.24 is not installed"; it is, since stage 3',
    ('power-profiles-daemon', 3): 'example: listing the power profiles',
    ('power-profiles-daemon', 4): 'example: choosing a power profile',
    ('power-profiles-daemon', 5): 'example: choosing how the processor\'s speed is set, by hand',
    ('gpm', 1): 'the manual in more formats, needs texlive',
    ('gpm', 3): 'installs the manual of block 1, which is not made',
    ('gpm', 5): 'only "If the mentioned parameters don\'t suit your needs"; they suit: /dev/input/mice is the '
                'kernel\'s mouse interface (INPUT_MOUSEDEV)',
    ('libnl', 2): 'API documentation, downloaded separately, optional ("If you wish")',
    ('wpa_supplicant', 6): 'a wireless network to connect to; the machine has no WiFi',
    ('wpa_supplicant', 7): 'a wireless network to connect to; the machine has no WiFi',
    ('wpa_supplicant', 8): 'a wireless network to connect to; the machine has no WiFi',
    # stage 8
    ('librest', 1): 'API documentation, needs Gi-DocGen',
    ('gnome-online-accounts', 1): 'API documentation, needs Gi-DocGen',
    ('libgweather', 1): 'API documentation, needs Gi-DocGen',
    ('libpeas', 1): 'API documentation, needs Gi-DocGen',
    ('libshumate', 1): 'API documentation, needs Gi-DocGen',
    ('tinysparql', 0): 'only when upgrading from a version known as Tracker; it was not installed before',
    ('tinysparql', 3): 'man pages, need asciidoc, which is not installed',
    ('gexiv2', 1): 'the test suite, which is not run',
    ('localsearch', 0): 'only when upgrading from a version known as tracker-miners; it was not installed before',
    ('localsearch', 1): 'a longer time limit for the tests, which are not run',
    ('localsearch', 3): 'the test suite, which is not run',
    ('xdg-desktop-portal-gnome', 2): 'only for a DESTDIR install',
    ('dconf', 2): 'the editor, optional ("optionally install the editor")',
    ('dconf', 3): 'installs the editor of block 2, which is not built',
    ('libportal', 0): 'only "If a previous version of libportal is installed"; it was not installed before',
    ('libportal', 3): 'API documentation, needs Gi-DocGen',
    ('nautilus', 0): 'only "If you are upgrading from a previous version"; Nautilus was not installed before',
    ('nautilus', 2): 'API documentation, needs Gi-DocGen',
    ('nautilus', 4): 'only for a DESTDIR install',
    ('mutter', 2): 'the test suite, which is not run',
    ('mutter', 4): 'example: Mutter alone as a Wayland compositor; here GNOME Shell runs it',
    ('mutter', 5): 'example: Mutter inside another Wayland session',
    ('gnome-shell', 2): 'the test suite, which is not run',
    ('gnome-session', 2): 'only "If you generated the documentation"; it is not generated',
    ('gnome-session', 3): 'starting GNOME without a display manager; here GDM starts it',
    ('gdm', 5): 'the book\'s command runs as the user gdm, which the book no longer creates: GDM 50 runs its login '
                'screen as "dynamic users created with userdb" (its page), so the command would fail. And it is not '
                'needed here: GNOME\'s power plugin does not suspend a virtual machine ("don\'t do any power saving '
                'if we\'re a VM", gnome-settings-daemon-50.1, plugins/power/gsd-power-manager.c); МОЛЧАНИЕ-КНИГИ.md',
}
# The Xorg introduction page: "If you've decided to use the standard /usr prefix, you must omit
# the remainder of this page and continue at util-macros".
for i in range(5, 11):
    SKIP[('xorg7', i)] = 'for a prefix other than /usr; the book: with /usr, "omit the remainder of this page"'
# "Configuring MIT Kerberos V5": a Kerberos server (KDC) of one's own, with example names in angle
# brackets, and tests of it by hand. GNOME Control Center and Samba need the library only.
for i in range(5, 16):
    SKIP[('mitkrb', i)] = 'a Kerberos server (KDC) of one\'s own and tests of it by hand; GNOME needs the library only'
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
    # Qt 6 is not built (WAIVED): the switch the page gives for that. Without it CMake stops:
    # "Could not find the 6.4 version of Qt6Core".
    ('poppler', 0): ('      -D ENABLE_QT5=OFF             \\\n',
                     '      -D ENABLE_QT5=OFF             \\\n      -D ENABLE_QT6=OFF             \\\n',
                     'adds -D ENABLE_QT6=OFF; the book: "Use this parameter if Qt-6.11.2 is not installed"'),
}
# Mesa again in stage 6 (AGAIN): the choices of stage 3, but now with one Vulkan driver. The page:
# "You should probably add the swrast option as a backup driver unless you don't need Vulkan at all".
# A key with a stage number counts in that stage instead of the one without.
CHANGE[('mesa', 2, 6)] = CHANGE[('mesa', 2)][:2] + [
    ('-D vulkan-drivers=auto ', '-D vulkan-drivers=swrast ',
     'only swrast, "for using the CPU for 3D rasterization ... it should be only used if the GPU is not '
     'supported by other drivers": QEMU\'s standard VGA card has no 3D driver'),
]
# Mesa again in stage 7 (AGAIN): the drivers of stage 6, but the book's platforms, x11 and wayland.
CHANGE[('mesa', 2, 7)] = CHANGE[('mesa', 2, 6)][1:]
# "To allow regular users to configure network connections, you should add them to the netdev group"
CHANGE[('NetworkManager', 8)] = ('<username>', USER, f'the normal user {USER}: "To allow regular users to configure '
                                 'network connections, you should add them to the netdev group"')
# The page WebKitGTK, in its text and not in a command: "some source files of this package require
# more than 4 GiB of RAM to be built. As the result, you should pass -j <N> to ninja (replacing <N>
# with the quotient of the amount of available RAM and 4 GiB) to limit the number of parallel jobs
# and avoid the job from being killed by the kernel OOM killer". The RAM is MemTotal of
# /proc/meminfo; at least one job, since ninja takes -j0 as "no limit". Both builds, GTK 3 and GTK 4.
WEBKIT_JOBS = ('\nninja', '\nninja -j$(awk \'/^MemTotal:/ { n = int($2 / (4 * 1024 * 1024)); print (n < 1 ? 1 : n) }\' '
                          '/proc/meminfo)',
               '-j <N> for ninja, "the quotient of the amount of available RAM and 4 GiB": "some source files of '
               'this package require more than 4 GiB of RAM to be built"')
CHANGE[('webkitgtk', 0)] = WEBKIT_JOBS
CHANGE[('webkitgtk', 2)] = WEBKIT_JOBS
# Lines put in front of a block.
BEFORE = {
    # "simply change to the directory, and as the root user, execute ... make install-<unit>"
    ('openssh', 7): f'cd {SRC}/{UNITS}',
    ('iptables', 4): f'cd {SRC}/{UNITS}',
    # BLFS 3, "Configuring for Adding Users": "create an /etc/skel directory and make sure it
    # is writable only by the system administrator"
    ('postlfs-config-profile', 7): 'install -v -dm755 /etc/skel',
    ('TTF-and-OTF-fonts', 0): '# The book\'s example, the DejaVu fonts (DEJAVU_DL in gen_blfs.py): this step runs in their unpacked folder.',
    ('gpm', 4): f'cd {SRC}/{UNITS}',
    # NetworkManager takes the network over from systemd-networkd after the next boot.
    ('NetworkManager', 9): '''# The book, just before this block: "If using Network Manager to manage an interface, any previous
# configuration for that interface should be removed". LFS 9.2.1 made it for systemd-networkd
# (build/steps/124-ch9-network.sh).
rm -fv /etc/systemd/network/10-eth-dhcp.network
# LFS 9.2.1: "If you will not use systemd-networkd for network configuration", disable this service.
# Waiting for the network is NetworkManager-wait-online's job now: "systemctl enable NetworkManager"
# below enables it too (its unit says "Also=NetworkManager-wait-online.service").
systemctl disable systemd-networkd-wait-online''',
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
    # stages 7 and 8
    ('poppler', 'qt6'): 'the book: "(required for PDF support in okular-26.04.3)"; Okular is a KDE program, not built',
    ('gjs', 'valgrind'): 'not recommended: the book lists it under "Optional (for tests)", and the tests are not run',
    ('xdg-utils', 'Links'): 'the book: "one of Lynx-2.9.3, Links-2.30, or W3m"; Lynx is built before it',
    ('mupdf', 'x-window-system'): 'the book: "Required (runtime): a graphical environment"; Xorg came in stage 3, '
                                  'and GNOME is built in stage 8',
    ('libportal', 'xdg-desktop-portal-lxqt'): 'the book: "(if running a LXQt desktop environment)"; this one is GNOME',
}
# The pages' "Command Explanations" give switches for when a package is missing: "Use this parameter if
# Qt-6.11.2 is not installed" (poppler), "Omit this command if you've not installed libssh2" (rust).
# check_switches finds every one whose package is not built and stops, unless the commands follow it
# (a switch added or removed in CHANGE) or the reason for not following it is here.
SWITCH_NOT_FOLLOWED = {
    ('libvpx', '--target=generic-gnu'): 'the book: "without nasm and yasm installed"; NASM is built (stage 5), '
                                        'and the page takes either one (WAIVED)',
    ('gcr', '-D gtk_doc=true'): 'a slip of the book: these words are about -D gtk_doc=false, which its commands have '
                                '(the page Gcr-4 says the same of -D gtk_doc=false); see МОЛЧАНИЕ-КНИГИ.md',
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
    # The third one, LSM, is a list of names, not a switch (KERNEL_LIST).
    'localsearch': ['SECURITY', 'SECURITY_LANDLOCK'],
}
# Options that are lists of names, and the name a page wants in the list. Localsearch: "(landlock)
# Ordered list of enabled LSMs", and "List more Linux Security Modules here (separated with comma)
# if needed". The list LFS's configuration gets from the kernel starts with landlock already.
KERNEL_LIST = {
    'localsearch': ('LSM', 'landlock'),
}
# Pages whose kernel options this system does not need, and why.
KERNEL_SKIP = {
    'keyutils': '"If running the test suite, some tests needs the following kernel features"; the tests are not run',
    'bluez': '"If you are building this package to use bluetooth devices (rather than as a build dependency)": '
             'here it is a build dependency of PipeWire, and the machine has no Bluetooth',
    'cups': '"If you want to use the kernel usblp driver" and "If you have a parallel printer"; the machine has '
            'no printer',
    'NetworkManager': '"If you wish to run the tests"; the tests are not run',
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
    for d in UNLINKED.get(sec['id'], []):
        lines.append(f'# extra, named on the page without a link (UNLINKED in gen_blfs.py): {d["url"]}')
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


# What the book says in "Command Explanations", sentence by sentence (a dot inside a version number does
# not end one): a switch to add, "Use this switch if you haven't installed GTK-4.22.4", "This switch
# allows building libblockdev without libnvme-1.16.2 installed"; a switch or command to leave out,
# "Remove if you don't have Vala-0.56.19 installed"; and the words that say a package is missing.
SENTENCE_END = re.compile(r'\.(?:\s+|$)')
TO_ADD = re.compile(r"\b(?:use|add|pass) (?:this|these|the) (?:switch|option|parameter|flag)e?s?\b.*?\bif\b(.*)"
                    r"|\ballow(?:s|ing)?(?: to)? build(?:ing)?\b(.*\bwithout\b.*\binstalled\b.*)", re.I)
TO_LEAVE_OUT = re.compile(r"\b(?:remove|omit|drop|delete)\b.*?\bif\b(.*)", re.I)
IS_MISSING = re.compile(r"\bnot (?:yet )?installed\b|n't installed\b|\b(?:do not|don't) have\b|\bwithout\b|"
                        r"\b(?:do not|don't) want\b|\bnot available\b", re.I)
NEVER_WANTED = re.compile(r"\b(?:do not|don't) (?:want|plan) to install\b", re.I)


def page_names():
    """How a text may name each package page: with its version, "GTK-4.22.4" (the title, as links print
    it), "GTK-4", "GTK4"; and the bare name, "boost", if no other page has it (GTK 3 and GTK 4 do). Not
    as the start of a longer name: "GTK-Doc"."""
    split = {sid: re.match(r'(.+?)-(\d+)\b', s['title']) for sid, s in by_id.items() if s.get('downloads')}
    owners = {}
    for sid, m in split.items():
        owners.setdefault((m[1] if m else by_id[sid]['title']).lower(), []).append(sid)
    full, bare = {}, {}
    for sid, m in split.items():
        title = by_id[sid]['title']
        variants = [title] + ([f'{m[1]}-{m[2]}', f'{m[1]}{m[2]}'] if m else [])
        full[sid] = re.compile(r'(?<![\w-])(?:' + '|'.join(map(re.escape, variants)) + r')(?!\w|-[A-Za-z])', re.I)
        if m and len(owners[m[1].lower()]) == 1:
            bare[sid] = re.compile(r'(?<![\w-])' + re.escape(m[1]) + r'(?!\w|-[A-Za-z])', re.I)
    return full, bare


def check_switches(pages, earlier):
    """Every switch the book gives for a missing package is followed: the ones to add are in the
    step's commands, the ones to leave out are not. A package is missing if it is not built before the
    page; "if you don't want to install GeoClue-2.8.2", if no stage builds it."""
    anywhere = {sid for st in (STAGE1, STAGE2, STAGE3, STAGE4, STAGE5, STAGE6, STAGE7, STAGE8) for sid, _ in st}
    full, bare = page_names()
    problems, followed, before = [], set(), set(earlier)
    for name, _, _ in plan:
        sid = name.split('-', 1)[1]
        if sid not in dict(pages):
            continue
        text = open(os.path.join(out, 'steps', name + '.sh'), encoding='utf-8').read()
        live = re.sub(r'\s+', '', '\n'.join(l for l in text.splitlines() if not l.lstrip().startswith('#')))
        deps = [d for kind in by_id[sid].get('deps', {}).values() for d in kind['ids']]
        for e in by_id[sid].get('explanations', []):
            # a bare name, such as "boost", only for the page's dependencies and the pages the paragraph
            # links to: as a page of its own, "build" (pypa-build) would be any "build" in the text
            pattern = {d: [full[d]] + ([bare[d]] if d in bare and d in deps + e['links'] else []) for d in full}
            for sentence in SENTENCE_END.split(e['text']):
                for switch in e['switches']:
                    m = (TO_ADD if switch['kind'] == 'option' else TO_LEAVE_OUT).search(sentence)
                    # a note in parentheses is not the condition: "if you have not installed boost (the
                    # Splash backend for Qt6 recommends boost)"
                    cond = m and re.sub(r'\([^()]*\)', '', next(g for g in m.groups() if g is not None))
                    if not cond or not IS_MISSING.search(cond):
                        continue
                    gone = [d for d, ps in pattern.items() if d != sid and any(p.search(cond) for p in ps) and
                            d not in (anywhere if NEVER_WANTED.search(cond) else before)]
                    if not gone:
                        continue
                    # "-D ENABLE_QT6=OFF", "--without-btrfs --without-mdraid": each switch, a short one with its value
                    units = re.findall(r'-[A-Za-z]\s+\S+|\S+', switch['text']) if switch['kind'] == 'option' \
                        else [switch['text']]
                    has = [re.sub(r'\s+', '', u) in live for u in units]
                    if (all(has) if switch['kind'] == 'option' else not any(has)):
                        continue
                    key = (sid, switch['text'])
                    if key in SWITCH_NOT_FOLLOWED:
                        followed.add(key)
                        continue
                    todo = 'add' if switch['kind'] == 'option' else 'leave out'
                    problems.append(f'{name}: the book says to {todo} "{switch["text"]}" ("{sentence.strip()}"), '
                                    f'and {", ".join(gone)} is not built before it: follow it in CHANGE, or put '
                                    f'the reason not to in SWITCH_NOT_FOLLOWED')
        before.add(sid)
    for key in SWITCH_NOT_FOLLOWED:
        if key[0] in dict(pages) and key not in followed:
            problems.append(f'SWITCH_NOT_FOLLOWED: {key} is not needed any more')
    return problems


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


def kernel_list_check(sids, config):
    """Lines that prove each option of KERNEL_LIST has its name in the list."""
    lines = ''
    for sid in sids:
        if sid in KERNEL_LIST:
            option, name = KERNEL_LIST[sid]
            lines += (f'# Page "{sid}": {name} in the list {option} (KERNEL_LIST in gen_blfs.py).\n'
                      f'grep -Eq \'^CONFIG_{option}="([^"]*,)?{name}(,[^"]*)?"$\' {config} || '
                      f'{{ echo "NOT IN THE LIST {option}: {name}"; bad=1; }}\n')
    return lines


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
        kernel_list_check(sids, '.config') + '[ "$bad" = 0 ]\nmake\n')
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
    lists = [KERNEL_LIST[sid][0] for sid in sids if sid in KERNEL_LIST]
    body = intro + f'''bad=0
for o in {' '.join(on)}; do grep -Eq "^CONFIG_$o=(y|m)$" {config[0]} || {{ echo "NOT ENABLED: $o"; bad=1; }}; done
''' + (f'for o in {" ".join(off)}; do ! grep -Eq "^CONFIG_$o=(y|m)$" {config[0]} || {{ echo "NOT DISABLED: $o"; bad=1; }}; done\n' if off else '') + \
        kernel_list_check(sids, config[0]) + f'''[ "$bad" = 0 ]
grep -E "^CONFIG_({'|'.join(on + lists)})=" {config[0]}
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
        for d in UNLINKED.get(sid, []):
            if not any(d['url'] in b['before'] for b in by_id[sid]['blocks']):
                sys.exit(f'{sid}: the page does not name {d["url"]}')
            if any(x['file'] == d['file'] for x in by_id[sid]['downloads']):
                sys.exit(f'{sid}: the extractor takes {d["file"]} now; drop it from UNLINKED')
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


def once_in_stage(pages, n, earlier):
    """A page comes once in a stage; a page of an earlier stage only with its reason in AGAIN."""
    sids = [sid for sid, _ in pages]
    for sid in sids:
        if sids.count(sid) > 1:
            sys.exit(f'{sid} is in stage {n} twice')
        if sid in earlier and (sid, n) not in AGAIN:
            sys.exit(f'{sid} was built in an earlier stage: add it to AGAIN, with the reason')


def kernel_pages(pages, n=None):
    """The pages that ask for kernel options, without KERNEL_SKIP, and without the pages that stage n
    builds again (AGAIN): their options went in when they were first built."""
    return [sid for sid, _ in pages if by_id[sid].get('kernel') and sid not in KERNEL_SKIP and (sid, n) not in AGAIN]


def stage6():
    earlier = [sid for sid, _ in STAGE1 + STAGE2 + STAGE3 + STAGE4 + STAGE5] + [PROFILE[0]]
    check_deps(STAGE6, earlier)
    once_in_stage(STAGE6, 6, earlier)
    for sid in KERNEL_SKIP:
        if not by_id[sid].get('kernel'):
            sys.exit(f'KERNEL_SKIP: the page {sid} asks for no kernel options')
    dls, tarballs = stage_downloads(STAGE6)
    sources_step(6, 'system', dls)
    # The new kernel starts from LFS's configuration again: the options of stages 2, 3 and 5 go in once more.
    new = kernel_pages(STAGE6, 6)
    ksids = list(dict.fromkeys(['iptables'] + kernel_pages(STAGE3) + kernel_pages(STAGE5) + new))
    skipped = [sid for sid in KERNEL_SKIP if sid in dict(STAGE6)]
    tarball, body = kernel_step(ksids, '.before-volman', 'prove the options of these pages took effect',
                                f'''# Stage 6, the kernel: LFS 13.1 chapter 10.3 "Linux-{{version}}" once more, with the same commands
# as when LFS was built (build/steps/{{name}}.sh), plus the options of the pages of stages 2, 3 and 5,
# as the kernel that runs now has them, and of the pages {', '.join(f'"{s}"' for s in new)}.
# Not of {' and '.join(f'"{s}"' for s in skipped)} (KERNEL_SKIP in gen_blfs.py).
# The system runs the new kernel after the next boot.
''')
    add('kernel', 'system', tarball, body)
    for sid, wanted in STAGE6:
        note = f'# Built again (AGAIN in gen_blfs.py): {AGAIN[(sid, 6)]}.\n' if (sid, 6) in AGAIN else ''
        add(sid, 'system', tarballs[sid], header(by_id[sid]) + note + render(sid, wanted))


def stage7():
    earlier = [sid for sid, _ in STAGE1 + STAGE2 + STAGE3 + STAGE4 + STAGE5 + STAGE6] + [PROFILE[0]]
    check_deps(STAGE7, earlier)
    once_in_stage(STAGE7, 7, earlier)
    dls, tarballs = stage_downloads(STAGE7)
    sources_step(7, 'system', dls)
    # The new kernel starts from LFS's configuration again: the options of stages 2, 3, 5 and 6 go in
    # once more. Stage 8's go in now too: the system boots between the two stages anyway.
    new, later = kernel_pages(STAGE7, 7), kernel_pages(STAGE8, 8)
    ksids = list(dict.fromkeys(['iptables'] + kernel_pages(STAGE3) + kernel_pages(STAGE5) +
                               kernel_pages(STAGE6, 6) + new + later))
    skipped = [sid for sid in KERNEL_SKIP if sid in dict(STAGE7)]
    tarball, body = kernel_step(ksids, '.before-gnome', 'prove the options of these pages took effect',
                                f'''# Stage 7, the kernel: LFS 13.1 chapter 10.3 "Linux-{{version}}" once more, with the same commands
# as when LFS was built (build/steps/{{name}}.sh), plus the options of the pages of stages 2, 3, 5 and 6,
# as the kernel that runs now has them, of the pages {' and '.join(f'"{s}"' for s in new)}, and of the page
# {' and '.join(f'"{s}"' for s in later)} of stage 8: the system boots between the two stages anyway.
# Not of {' and '.join(f'"{s}"' for s in skipped)} (KERNEL_SKIP in gen_blfs.py).
# The system runs the new kernel after the next boot.
''')
    add('kernel', 'system', tarball, body)
    for sid, wanted in STAGE7:
        note = f'# Built again (AGAIN in gen_blfs.py): {AGAIN[(sid, 7)]}.\n' if (sid, 7) in AGAIN else ''
        add(sid, 'system', tarballs[sid], header(by_id[sid]) + note + render(sid, wanted))


def stage8():
    earlier = [sid for sid, _ in STAGE1 + STAGE2 + STAGE3 + STAGE4 + STAGE5 + STAGE6 + STAGE7] + [PROFILE[0]]
    check_deps(STAGE8, earlier)
    once_in_stage(STAGE8, 8, earlier)
    dls, tarballs = stage_downloads(STAGE8)
    sources_step(8, 'system', dls)
    kernel = kernel_pages(STAGE8, 8)
    pages = f'The page "{kernel[0]}" asks' if len(kernel) == 1 else \
        'The pages ' + ', '.join(f'"{s}"' for s in kernel) + ' ask'
    kernel_check_step(kernel, f'''# {pages} for kernel options. Stage 7 built the kernel with them
# already, so it is not built again: this step proves it.
''')
    for sid, wanted in STAGE8:
        add(sid, 'system', tarballs[sid], header(by_id[sid]) + render(sid, wanted))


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
elif stage == 7:
    stage7()
elif stage == 8:
    stage8()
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
STAGES = [STAGE1, STAGE2, STAGE3, STAGE4, STAGE5, STAGE6, STAGE7, STAGE8]
problems += check_switches(STAGES[stage - 1], [sid for st in STAGES[:stage - 1] for sid, _ in st] + [PROFILE[0]])
if problems:
    sys.exit('\n'.join(problems))
print(len(plan), 'steps,', len(downloads), 'downloads')
