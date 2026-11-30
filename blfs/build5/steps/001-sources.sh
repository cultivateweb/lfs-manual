# BLFS sources of this stage go to /sources/blfs. The LFS system downloads them itself, with the
# wget it got in stage 1, and checks each file against the MD5 sum the book gives on its page.
# A file that does not come from the address on its page, or comes with another MD5 sum, is taken
# from the BLFS package server, as the book says (MIRROR in gen_blfs.py). A file already here is
# kept only if its MD5 sum is right.
# xscreensaver-6.15.tar.gz is gone from the address on its page:
#   https://www.jwz.org/xscreensaver/xscreensaver-6.15.tar.gz
# It comes from the BLFS package server instead, as the book says (MOVED in gen_blfs.py).
mkdir -pv /sources/blfs
cd /sources/blfs
cat > md5sums.stage5 << "EOF"
333ad150991097a627755b752b87f9ff  fribidi-1.0.16.tar.xz  https://github.com/fribidi/fribidi/releases/download/v1.0.16/fribidi-1.0.16.tar.xz
db575fb41bbda127e0147e401f36f8ac  cairo-1.18.4.tar.xz  https://www.cairographics.org/releases/cairo-1.18.4.tar.xz
7b5640fd9adfa24554a88b2b9a6cd3f3  pango-1.58.2.tar.xz  https://download.gnome.org/sources/pango/1.58/pango-1.58.2.tar.xz
ec7f236467bcaeb57b69601d4913c5b7  graphviz-15.1.1.tar.bz2  https://gitlab.com/graphviz/graphviz/-/archive/15.1.1/graphviz-15.1.1.tar.bz2
a2dc825de503fad703584cfb0ed50302  vala-0.56.19.tar.xz  https://download.gnome.org/sources/vala/0.56/vala-0.56.19.tar.xz
8e30b7735333f74d80c379e15d9da145  libxfce4util-4.20.1.tar.bz2  https://archive.xfce.org/src/xfce/libxfce4util/4.20/libxfce4util-4.20.1.tar.bz2
ca596ff0a9be7fa655bb09cb05458644  xfconf-4.20.0.tar.bz2  https://archive.xfce.org/src/xfce/xfconf/4.20/xfconf-4.20.0.tar.bz2
b3851a1d2dd684f7ea1a1d032e2a7dfb  gsettings-desktop-schemas-50.1.tar.xz  https://download.gnome.org/sources/gsettings-desktop-schemas/50/gsettings-desktop-schemas-50.1.tar.xz
1082626c9a82694b7900f8283b20dfac  at-spi2-core-2.60.6.tar.xz  https://download.gnome.org/sources/at-spi2-core/2.60/at-spi2-core-2.60.6.tar.xz
6376255e2e505100e01b20c2dafa7faf  bubblewrap-0.11.2.tar.xz  https://github.com/containers/bubblewrap/releases/download/v0.11.2/bubblewrap-0.11.2.tar.xz
541978f73749499e9e0277bfe5a3c868  lcms2-2.19.1.tar.gz  https://github.com/mm2/Little-CMS/releases/download/lcms2.19.1/lcms2-2.19.1.tar.gz
33a3a5d4c526a739515ff4dc53cdc192  libseccomp-2.6.1.tar.gz  https://github.com/seccomp/libseccomp/releases/download/v2.6.1/libseccomp-2.6.1.tar.gz
31ba022fff8de3065b5bc5ad5559188c  nasm-3.02.tar.xz  https://www.nasm.us/pub/nasm/releasebuilds/3.02/nasm-3.02.tar.xz
4a689bbc27ec095d253ed8d241077ad5  libaom-3.14.1.tar.gz  https://storage.googleapis.com/aom-releases/libaom-3.14.1.tar.gz
e9a8ccb8185b5191e712b8a5fa1d1bfc  libde265-1.1.1.tar.gz  https://github.com/strukturag/libde265/releases/download/v1.1.1/libde265-1.1.1.tar.gz
0a7edcf495aba9f320047d61647d610b  x265_4.2.tar.gz  https://bitbucket.org/multicoreware/x265_git/downloads/x265_4.2.tar.gz
26fd31d0591ab927ef1a638de64cb2da  libheif-1.23.1.tar.gz  https://github.com/strukturag/libheif/releases/download/v1.23.1/libheif-1.23.1.tar.gz
8fbfae9a5ecbc278ae7f761ecb6d1285  brotli-1.2.0.tar.gz  https://github.com/google/brotli/archive/v1.2.0/brotli-1.2.0.tar.gz
a70e90ff780e9ebee9cb84b82bbd46a7  giflib-6.1.3.tar.gz  https://sourceforge.net/projects/giflib/files/giflib-6.1.3.tar.gz
9d335797777e17f827c7980b8313a34b  highway-1.4.0.tar.gz  https://github.com/google/highway/archive/1.4.0/highway-1.4.0.tar.gz
a80f9f1c735b57d3cdd66daed1ba6bb4  libjpeg-turbo-3.2.0.tar.gz  https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/3.2.0/libjpeg-turbo-3.2.0.tar.gz
a0fd3ac7b474525dadb99bbcb5d814f9  libjxl-0.12.0.tar.gz  https://github.com/libjxl/libjxl/archive/v0.12.0/libjxl-0.12.0.tar.gz
2a12da2133476b7b36fbfcadd7133315  gdk-pixbuf-2.44.7.tar.xz  https://download.gnome.org/sources/gdk-pixbuf/2.44/gdk-pixbuf-2.44.7.tar.xz
b6247bf8f5eac962f001ee8a37f1c25f  cargo-c-0.10.24.tar.gz  https://github.com/lu-zero/cargo-c/archive/v0.10.24/cargo-c-0.10.24.tar.gz
bf6d56ffe4cfa5426cf1a67bcabdf5ce  librsvg-2.62.3.tar.xz  https://download.gnome.org/sources/librsvg/2.62/librsvg-2.62.3.tar.xz
d9224a846ad1ed964d07e1ebb48d4458  glycin-2.1.5.tar.xz  https://download.gnome.org/sources/glycin/2.1/glycin-2.1.5.tar.xz
ef14f3af03bcde9ed134aad626bdbaad  hicolor-icon-theme-0.18.tar.xz  https://icon-theme.freedesktop.org/releases/hicolor-icon-theme-0.18.tar.xz
a8f16a62662ec13e55ca255a7c036ee3  iso-codes-v4.20.1.tar.gz  https://salsa.debian.org/iso-codes-team/iso-codes/-/archive/v4.20.1/iso-codes-v4.20.1.tar.gz
64c593ccf6820635765a952ec5f34fbb  wayland-1.26.0.tar.xz  https://gitlab.freedesktop.org/wayland/wayland/-/releases/1.26.0/downloads/wayland-1.26.0.tar.xz
5685f769a227f2d4143d983ad07edaba  wayland-protocols-1.49.tar.xz  https://gitlab.freedesktop.org/wayland/wayland-protocols/-/releases/1.49/downloads/wayland-protocols-1.49.tar.xz
07f838f575d62c267cfc53eaf5ee739b  libxkbcommon-1.13.2.tar.gz  https://github.com/lfs-book/libxkbcommon/archive/v1.13.2/libxkbcommon-1.13.2.tar.gz
aba273b7ce6ef1ce8c17491f81aadce6  libxkbcommon-1.13.2-upstream_fix-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/libxkbcommon-1.13.2-upstream_fix-1.patch
4dfad1e56bf8ad25dfab58add17e7146  gtk-3.24.52.tar.xz  https://download.gnome.org/sources/gtk/3.24/gtk-3.24.52.tar.xz
a03d8d68377a88fcf06e090ba6a6ec2f  adwaita-icon-theme-50.0.tar.xz  https://download.gnome.org/sources/adwaita-icon-theme/50/adwaita-icon-theme-50.0.tar.xz
2cd77326d4dcaed9a5a23a1232fb38e9  startup-notification-0.12.tar.gz  https://www.freedesktop.org/software/startup-notification/releases/startup-notification-0.12.tar.gz
ce54074a9ed7964b4a3274e8ac74d949  libxfce4ui-4.20.2.tar.bz2  https://archive.xfce.org/src/xfce/libxfce4ui/4.20/libxfce4ui-4.20.2.tar.bz2
f059ec3d8686d4b322c42d19ebec0366  exo-4.20.0.tar.bz2  https://archive.xfce.org/src/xfce/exo/4.20/exo-4.20.0.tar.bz2
fe17e9cb15a62013e0086183a446e89e  garcon-4.20.0.tar.bz2  https://archive.xfce.org/src/xfce/garcon/4.20/garcon-4.20.0.tar.bz2
61938ba1c41f38c9c12033aca5706598  libwnck-43.3.tar.xz  https://download.gnome.org/sources/libwnck/43/libwnck-43.3.tar.xz
bea58046e67b4274c022fcff893fa350  xfce4-dev-tools-4.20.0.tar.bz2  http://archive.xfce.org/src/xfce/xfce4-dev-tools/4.20/xfce4-dev-tools-4.20.0.tar.bz2
07f1de937ff5b830280f6157221164eb  hwdata-0.410.tar.gz  https://github.com/vcrhonek/hwdata/archive/v0.410/hwdata-0.410.tar.gz
af9f07493bd5ff560a98b95ea4c5c129  libdisplay-info-0.4.0.tar.xz  https://gitlab.freedesktop.org/emersion/libdisplay-info/-/releases/0.4.0/downloads/libdisplay-info-0.4.0.tar.xz
7f409dec4961e9340a29b273029453d2  libxfce4windowing-4.20.7.tar.bz2  https://archive.xfce.org/src/xfce/libxfce4windowing/4.20/libxfce4windowing-4.20.7.tar.bz2
c4c7919a07c2c48cffea7a608ea86803  xfce4-panel-4.20.8.tar.bz2  https://archive.xfce.org/src/xfce/xfce4-panel/4.20/xfce4-panel-4.20.8.tar.bz2
46da30a1c69101c3a13fa660d9ab7b73  libgudev-238.tar.xz  https://download.gnome.org/sources/libgudev/238/libgudev-238.tar.xz
529275432dff072f63d4ed0f1f961384  libogg-1.3.6.tar.xz  https://downloads.xiph.org/releases/ogg/libogg-1.3.6.tar.xz
50902641d358135f06a8392e61c9ac77  libvorbis-1.3.7.tar.xz  https://downloads.xiph.org/releases/vorbis/libvorbis-1.3.7.tar.xz
c14c9f94f78f76924c13668954997a33  alsa-lib-1.2.16.1.tar.bz2  https://www.alsa-project.org/files/pub/lib/alsa-lib-1.2.16.1.tar.bz2
ecf54bb25d1719e5788c94774ec8ce44  alsa-ucm-conf-1.2.16.1.tar.bz2  https://www.alsa-project.org/files/pub/lib/alsa-ucm-conf-1.2.16.1.tar.bz2
3d16d7912727ea85ab90b9e5f3bc6e8a  gstreamer-1.28.6.tar.xz  https://gstreamer.freedesktop.org/src/gstreamer/gstreamer-1.28.6.tar.xz
084c3aeec023639d21ecbaf7d4460b21  Class-Inspector-1.36.tar.gz  https://cpan.metacpan.org/authors/id/P/PL/PLICEASE/Class-Inspector-1.36.tar.gz
bac4d924f3d863b00648ab56ec0dcbdc  File-ShareDir-Install-0.14.tar.gz  https://cpan.metacpan.org/authors/id/E/ET/ETHER/File-ShareDir-Install-0.14.tar.gz
0084f730f4e3d4d89703d92b3ea82f54  File-ShareDir-1.118.tar.gz  https://cpan.metacpan.org/authors/id/R/RE/REHSACK/File-ShareDir-1.118.tar.gz
f483e6b8541d60a84e4bf50803e476bc  XML-Parser-2.59.tar.gz  https://www.cpan.org/authors/id/T/TO/TODDR/XML-Parser-2.59.tar.gz
12e517cac2b57a0121cda351570f1e63  intltool-0.51.0.tar.gz  http://launchpad.net/intltool/trunk/0.51.0/+download/intltool-0.51.0.tar.gz
d7387912cfd275282d1ec94483cb2f62  sound-theme-freedesktop-0.8.tar.bz2  https://people.freedesktop.org/~mccann/dist/sound-theme-freedesktop-0.8.tar.bz2
34cb7e4430afaf6f447c4ebdb9b42072  libcanberra-0.30.tar.xz  https://0pointer.de/lennart/projects/libcanberra/libcanberra-0.30.tar.xz
63b8aa3272610d39c3114ffee292f1bc  libcanberra-0.30-wayland-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/libcanberra-0.30-wayland-1.patch
35bef24dc1e9a336394556d09345e078  libnotify-0.8.8.tar.xz  https://download.gnome.org/sources/libnotify/0.8/libnotify-0.8.8.tar.xz
d5bfe1fd8e8da9d64367a1f520d88633  xfce4-notifyd-0.9.7.tar.bz2  https://archive.xfce.org/src/apps/xfce4-notifyd/0.9/xfce4-notifyd-0.9.7.tar.bz2
7d6daadb0c241ebfaed2684950a67f74  thunar-4.20.9.tar.bz2  https://archive.xfce.org/src/xfce/thunar/4.20/thunar-4.20.9.tar.bz2
544cd05cf6ec8d16c8c812529d09b34b  tumbler-4.20.2.tar.bz2  https://archive.xfce.org/src/xfce/tumbler/4.20/tumbler-4.20.2.tar.bz2
e60f6c2521a985c6cfe09057d4fb2d69  xfce4-appfinder-4.20.0.tar.bz2  https://archive.xfce.org/src/xfce/xfce4-appfinder/4.20/xfce4-appfinder-4.20.0.tar.bz2
b0b0bacc2c6919515db8e863f0517db8  libusb-1.0.30.tar.bz2  https://github.com/libusb/libusb/releases/download/v1.0.30/libusb-1.0.30.tar.bz2
bf09da2eb695224e249e38077460414c  upower-v1.91.3.tar.bz2  https://gitlab.freedesktop.org/upower/upower/-/archive/v1.91.3/upower-v1.91.3.tar.bz2
021ff5a9f6111e3bedfad87dddf91420  xfce4-power-manager-4.20.1.tar.bz2  https://archive.xfce.org/src/xfce/xfce4-power-manager/4.20/xfce4-power-manager-4.20.1.tar.bz2
bb841dce889a26c89a1c2739970e9fbc  XML-Simple-2.25.tar.gz  https://www.cpan.org/authors/id/G/GR/GRANTM/XML-Simple-2.25.tar.gz
dd8108b56130b9eedc4042df634efa66  icon-naming-utils-0.8.90.tar.bz2  https://tango.freedesktop.org/releases/icon-naming-utils-0.8.90.tar.bz2
f14bed7f804e843189ffa7021141addd  gnome-icon-theme-3.12.0.tar.xz  https://download.gnome.org/sources/gnome-icon-theme/3.12/gnome-icon-theme-3.12.0.tar.xz
13af74dcb6011ecedf1e3ed122bd31fa  libxklavier-5.4.tar.bz2  https://people.freedesktop.org/~svu/libxklavier-5.4.tar.bz2
681c73af0e2db6f0e13ff61db265556c  xfce4-settings-4.20.5.tar.bz2  https://archive.xfce.org/src/xfce/xfce4-settings/4.20/xfce4-settings-4.20.5.tar.bz2
8789870145b82f5ba4f35c8a6522db2e  xfdesktop-4.20.2.tar.bz2  https://archive.xfce.org/src/xfce/xfdesktop/4.20/xfdesktop-4.20.2.tar.bz2
e74cfb30b6e9ebf9cbaac0827dd534e3  xfwm4-4.20.0.tar.bz2  https://archive.xfce.org/src/xfce/xfwm4/4.20/xfwm4-4.20.0.tar.bz2
06a4fff9179a98ea32ef41b6d83f6b19  glu-9.0.3.tar.xz  https://archive.mesa3d.org/glu/glu-9.0.3.tar.xz
65cd8d94841019763e1246df097612ff  xscreensaver-6.15.tar.gz  https://ftp.osuosl.org/pub/blfs/conglomeration/xscreensaver/xscreensaver-6.15.tar.gz
5678f1373ba51e0041b574c0411c696b  json-c-0.19.tar.gz  https://s3.amazonaws.com/json-c_releases/releases/json-c-0.19.tar.gz
61f56055b9d4564ad29bab799222e386  accountsservice-26.27.3.tar.bz2  https://gitlab.freedesktop.org/accountsservice/accountsservice/-/archive/26.27.3/accountsservice-26.27.3.tar.bz2
50ecad37c8342fb4a52f590db7530621  polkit-gnome-0.105.tar.xz  https://download.gnome.org/sources/polkit-gnome/0.105/polkit-gnome-0.105.tar.xz
83e8d2ee60fd4fa963f379f01a263bfd  polkit-gnome-0.105-consolidated_fixes-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/polkit-gnome-0.105-consolidated_fixes-1.patch
048a3f838449dd75d358779b528b0a63  xfce4-session-4.20.4.tar.bz2  https://archive.xfce.org/src/xfce/xfce4-session/4.20/xfce4-session-4.20.4.tar.bz2
ddcf64ffe15f1e1ed964a355db7a04f3  fast_float-8.2.10.tar.gz  https://github.com/fastfloat/fast_float/archive/v8.2.10/fast_float-8.2.10.tar.gz
7be257d8bfad55bc9eabb1288ad895be  fmt-12.2.0.tar.gz  https://github.com/fmtlib/fmt/archive/12.2.0/fmt-12.2.0.tar.gz
144401453f9f35e53938bcacfc59800e  nettle-4.0.tar.gz  https://ftpmirror.gnu.org/nettle/nettle-4.0.tar.gz
a97671c1839340c6b43c23ccb3237180  gnutls-3.8.13.tar.xz  https://www.gnupg.org/ftp/gcrypt/gnutls/v3.8/gnutls-3.8.13.tar.xz
a20af35e2a7c9737d97b7beae96e7146  simdutf-9.0.0.tar.gz  https://github.com/simdutf/simdutf/archive/v9.0.0/simdutf-9.0.0.tar.gz
9733f0218f72051999e42725fe5fbaa8  vte-0.84.1.tar.gz  https://gitlab.gnome.org/GNOME/vte/-/archive/0.84.1/vte-0.84.1.tar.gz
1662d52f7ffdcfde7c4ef76fd2358947  xfce4-terminal-1.2.0.tar.xz  https://archive.xfce.org/src/apps/xfce4-terminal/1.2/xfce4-terminal-1.2.0.tar.xz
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
done < md5sums.stage5
[ -z "$missing" ] || { echo "could not get:$missing"; exit 1; }
cut -d' ' -f1-3 md5sums.stage5 | md5sum -c
