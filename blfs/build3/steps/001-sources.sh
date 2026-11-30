# BLFS sources of this stage go to /sources/blfs. The LFS system downloads them itself, with the
# wget it got in stage 1, and checks each file against the MD5 sum the book gives on its page.
# A file that does not come from the address on its page, or comes with another MD5 sum, is taken
# from the BLFS package server, as the book says (MIRROR in gen_blfs.py). A file already here is
# kept only if its MD5 sum is right.
mkdir -pv /sources/blfs
cd /sources/blfs
cat > md5sums.stage3 << "EOF"
934c26eca3fada956356a30489e86291  Linux-PAM-1.7.2.tar.xz  https://github.com/linux-pam/linux-pam/releases/download/v1.7.2/Linux-PAM-1.7.2.tar.xz
f52e717bd330818c67bd57c897ec5a8e  shadow-4.20.2.tar.xz  https://github.com/shadow-maint/shadow/releases/download/4.20.2/shadow-4.20.2.tar.xz
e3f04ccc83a28ec5e80c5432bb8329f5  systemd-261.2.tar.gz  https://github.com/systemd/systemd/archive/v261.2/systemd-261.2.tar.gz
b3200b02ab80125b694bae887d7c1ca6  duktape-2.7.0.tar.xz  https://duktape.org/duktape-2.7.0.tar.xz
a7b736b570ef0e180c96a31715a00c78  icu4c-78.3-sources.tgz  https://github.com/unicode-org/icu/releases/download/release-78.3/icu4c-78.3-sources.tgz
b7b0123654f86ebf630a5cbedaafdece  libxml2-2.15.3.tar.xz  https://download.gnome.org/sources/libxml2/2.15/libxml2-2.15.3.tar.xz
03083e288e87a7e829e437358da7ef9e  docbook-xml-4.5.zip  https://archive.docbook.org/xml/4.5/docbook-xml-4.5.zip
2666d1488d6ced1551d15f31d7ed8c38  docbook-xsl-nons-1.79.2.tar.bz2  https://github.com/docbook/xslt10-stylesheets/releases/download/release/1.79.2/docbook-xsl-nons-1.79.2.tar.bz2
8457bd6ee6b06fbc6dc540e1b096f766  docbook-xsl-nons-1.79.2-stack_fix-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/docbook-xsl-nons-1.79.2-stack_fix-1.patch
84bb3f6ba7f5ee98af5dcd72e828c73e  libxslt-1.1.45.tar.xz  https://download.gnome.org/sources/libxslt/1.1/libxslt-1.1.45.tar.xz
39d10acfd1fc81b87f5de84418b88be9  docutils-0.23.tar.gz  https://files.pythonhosted.org/packages/source/d/docutils/docutils-0.23.tar.gz
b61c04cfbf55b0d24fbe64e4ac9e9d56  glib-2.88.3.tar.xz  https://download.gnome.org/sources/glib/2.88/glib-2.88.3.tar.xz
fa0f2ae76868bf35ff725f940d75ec16  gobject-introspection-1.86.0.tar.xz  https://download.gnome.org/sources/gobject-introspection/1.86/gobject-introspection-1.86.0.tar.xz
5f8baa7bac254ea9e65782f754a2880b  shared-mime-info-2.5.1.tar.gz  https://gitlab.freedesktop.org/xdg/shared-mime-info/-/archive/2.5.1/shared-mime-info-2.5.1.tar.gz
dec5d7265c802db1fde3980356931b7b  desktop-file-utils-0.28.tar.xz  https://www.freedesktop.org/software/desktop-file-utils/releases/desktop-file-utils-0.28.tar.xz
2cc95f1b02fc1de6c9e52db986642ec4  polkit-127.tar.gz  https://github.com/polkit-org/polkit/archive/127/polkit-127.tar.gz
5f683a1966834b0a6ae07b3680bcb863  util-macros-1.20.2.tar.xz  https://www.x.org/pub/individual/util/util-macros-1.20.2.tar.xz
15534fa6fb13a6a70afe7561c1424f3c  xorgproto-2025.1.tar.xz  https://xorg.freedesktop.org/archive/individual/proto/xorgproto-2025.1.tar.xz
4c9f81acf00b62e5de56a912691bd737  libXau-1.0.12.tar.xz  https://www.x.org/pub/individual/lib/libXau-1.0.12.tar.xz
ce0af51de211e4c99a111e64ae1df290  libXdmcp-1.1.5.tar.xz  https://www.x.org/pub/individual/lib/libXdmcp-1.1.5.tar.xz
c415553d2ee1a8cea43c3234a079b53f  xcb-proto-1.17.0.tar.xz  https://xorg.freedesktop.org/archive/individual/proto/xcb-proto-1.17.0.tar.xz
96565523e9f9b701fcb35d31f1d4086e  libxcb-1.17.0.tar.xz  https://xorg.freedesktop.org/archive/individual/lib/libxcb-1.17.0.tar.xz
c6c372a9d7754c66e0b77a8d34987a3b  libpng-1.6.58.tar.xz  https://downloads.sourceforge.net/libpng/libpng-1.6.58.tar.xz
1eef1ddd6def88814d1a65ce1f4dceb9  libpng-1.6.58-apng.patch.gz  https://downloads.sourceforge.net/sourceforge/libpng-apng/libpng-1.6.58-apng.patch.gz
5e78e6fdce5a61d3075e4c25e9852f84  freetype-2.14.3.tar.xz  https://downloads.sourceforge.net/freetype/freetype-2.14.3.tar.xz
db711bbe3822dd4fe51fad0cd78baa57  libuv-v1.52.1.tar.gz  https://dist.libuv.org/dist/v1.52.1/libuv-v1.52.1.tar.gz
535e3afec5f61d493f0b1b9e8bcf7539  libarchive-3.8.9.tar.xz  https://github.com/libarchive/libarchive/releases/download/v3.8.9/libarchive-3.8.9.tar.xz
3df2b4b51caa13b76032bfd2d11d4ab2  nghttp2-1.70.0.tar.xz  https://github.com/nghttp2/nghttp2/releases/download/v1.70.0/nghttp2-1.70.0.tar.xz
6911f0379d901db23619413f092b99ef  cmake-4.4.2.tar.gz  https://cmake.org/files/v4.4/cmake-4.4.2.tar.gz
1bccb985a7da01092bfb53bb5041e836  graphite2-1.3.14.tgz  https://github.com/silnrsi/graphite/releases/download/1.3.14/graphite2-1.3.14.tgz
4baccda978c92e5f27702ed8b3ceefa7  harfbuzz-14.3.1.tar.xz  https://github.com/harfbuzz/harfbuzz/releases/download/14.3.1/harfbuzz-14.3.1.tar.xz
ce819e229ca6fb7d1be47a192d6681a3  fontconfig-2.18.3.tar.xz  https://gitlab.freedesktop.org/api/v4/projects/890/packages/generic/fontconfig/2.18.3/fontconfig-2.18.3.tar.xz
97832e6f0a260936d28536e5349c22e5  dbus-1.16.2.tar.xz  https://dbus.freedesktop.org/releases/dbus/dbus-1.16.2.tar.xz
7fb9c51d33a680f724f34da41768b1d0  libxcvt-0.1.3.tar.xz  https://www.x.org/pub/individual/lib/libxcvt-0.1.3.tar.xz
34d749eab0fd0ffd519ac64798d79847  xcb-util-0.4.1.tar.xz  https://xcb.freedesktop.org/dist/xcb-util-0.4.1.tar.xz
0e70607bb5c2f7ecbc411e6a2fab8b22  libdrm-2.4.134.tar.xz  https://dri.freedesktop.org/libdrm/libdrm-2.4.134.tar.xz
9c09a897c23a34df7ba614ec2d7229e1  mako-1.4.1.tar.gz  https://files.pythonhosted.org/packages/source/M/Mako/mako-1.4.1.tar.gz
bb15429d8fb787e7d3f1c83ae129a999  yaml-0.2.5.tar.gz  https://github.com/yaml/libyaml/releases/download/0.2.5/yaml-0.2.5.tar.gz
775ad752cdb021193f3ef323228388d5  cython-3.2.9.tar.gz  https://github.com/cython/cython/releases/download/3.2.9/cython-3.2.9.tar.gz
dbc6f815cd75160ccf12e470be1c8d6e  pyyaml-6.0.3.tar.gz  https://files.pythonhosted.org/packages/source/P/PyYAML/pyyaml-6.0.3.tar.gz
69065494ebcb1150b2a329c1b3db7584  llvm-project-22.1.8.src.tar.xz  https://github.com/llvm/llvm-project/releases/download/llvmorg-22.1.8/llvm-project-22.1.8.src.tar.xz
9149a344a225b5a6ee626ed2d3b23c4b  llvm-22.1.8-upstream_fix-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/llvm-22.1.8-upstream_fix-1.patch
1a3ea044abc823e2db8c6041e5adcc4f  mesa-26.1.7.tar.xz  https://mesa.freedesktop.org/archive/mesa-26.1.7.tar.xz
03458f7d5bd20fe185a1c62ec122ca10  mesa-add_xdemos-5.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/mesa-add_xdemos-5.patch
793992635c45250028eaec226af416fc  xbitmaps-1.1.4.tar.xz  https://www.x.org/pub/individual/data/xbitmaps-1.1.4.tar.xz
d03e636d2f919bb21e77aec16a53247d  luit-20250912.tgz  https://invisible-mirror.net/archives/luit/luit-20250912.tgz
070993be1f010b09447ea24bab2c9846  xcursor-themes-1.0.7.tar.xz  https://www.x.org/pub/individual/data/xcursor-themes-1.0.7.tar.xz
575106aff79b589abe4aff6c4bff4782  xkeyboard-config-2.48.tar.xz  https://www.x.org/pub/individual/data/xkeyboard-config/xkeyboard-config-2.48.tar.xz
c08173c8e1d2cc79428d931c13ffda59  pixman-0.46.4.tar.gz  https://www.cairographics.org/releases/pixman-0.46.4.tar.gz
10c635557904aed5239a4885a7c4efb7  libepoxy-1.5.10.tar.xz  https://download.gnome.org/sources/libepoxy/1.5/libepoxy-1.5.10.tar.xz
74f97df306b8d6149d3d9898a1d44c6e  libtirpc-1.3.7.tar.bz2  https://downloads.sourceforge.net/libtirpc/libtirpc-1.3.7.tar.bz2
19c2d104a6c9ba85b4896ef75b2d1084  xorg-server-21.1.24.tar.xz  https://www.x.org/pub/individual/xserver/xorg-server-21.1.24.tar.xz
483ed7fdf7c1e7b7375c05a62848cce7  mtdev-1.1.7.tar.bz2  https://bitmath.org/code/mtdev/mtdev-1.1.7.tar.bz2
4202ff132e3efe95fe9ca2c4f8f119f7  libevdev-1.13.6.tar.xz  https://www.freedesktop.org/software/libevdev/libevdev-1.13.6.tar.xz
022aa3838b0cf8b932c0e4a4dbeac150  libinput-1.31.3.tar.gz  https://gitlab.freedesktop.org/libinput/libinput/-/archive/1.31.3/libinput-1.31.3.tar.gz
f8d0fb6987d843e688d597c2b66ec824  xf86-input-libinput-1.5.0.tar.xz  https://www.x.org/pub/individual/driver/xf86-input-libinput-1.5.0.tar.xz
2a337b776c904eab5b874eddc0124d4f  twm-1.0.13.1.tar.xz  https://www.x.org/pub/individual/app/twm-1.0.13.1.tar.xz
d0efec10b9f110a32e9b8f796e21782c  dejavu-fonts-ttf-2.37.tar.bz2  https://downloads.sourceforge.net/project/dejavu/dejavu/2.37/dejavu-fonts-ttf-2.37.tar.bz2
08193f9b11db32c37aad00be4e386933  xterm-411.tgz  https://invisible-mirror.net/archives/xterm/xterm-411.tgz
73ae5b4b4b839e13891f9c7d6970b150  xclock-1.2.1.tar.xz  https://www.x.org/pub/individual/app/xclock-1.2.1.tar.xz
e7430a710261c9129b1280f26cb159a5  xinit-1.4.4.tar.xz  https://www.x.org/pub/individual/app/xinit-1.4.4.tar.xz
EOF
mirror=https://ftp.osuosl.org/pub/blfs/13.1
missing=
while read -r md5 file url; do
  if [ -e "$file" ] && echo "$md5  $file" | md5sum -c --status; then continue; fi
  first=${file:0:1}
  for from in "$url" "$mirror/${first,,}/$file"; do
    rm -f "$file.part"
    if wget -nv -O "$file.part" "$from" && echo "$md5  $file.part" | md5sum -c --status; then
      mv -v "$file.part" "$file"
      continue 2
    fi
    size=$(stat -c %s "$file.part" 2>/dev/null || echo 0)
    title=$(grep -aom1 '<title>[^<]*' "$file.part" 2>/dev/null | cut -c8- || true)
    echo "not the file the book means: $from ($size bytes${title:+, a page titled \"$title\"})"
  done
  rm -f "$file.part" "$file"
  missing="$missing $file"
done < md5sums.stage3
[ -z "$missing" ] || { echo "could not get:$missing"; exit 1; }
cut -d' ' -f1-3 md5sums.stage3 | md5sum -c
