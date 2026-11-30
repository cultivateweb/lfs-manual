# BLFS sources of this stage go to /sources/blfs. The LFS system downloads them itself, with the
# wget it got in stage 1, and checks each file against the MD5 sum the book gives on its page.
# A file that does not come from the address on its page, or comes with another MD5 sum, is taken
# from the BLFS package server, as the book says (MIRROR in gen_blfs.py). A file already here is
# kept only if its MD5 sum is right.
mkdir -pv /sources/blfs
cd /sources/blfs
cat > md5sums.stage7 << "EOF"
1a3ea044abc823e2db8c6041e5adcc4f  mesa-26.1.7.tar.xz  https://mesa.freedesktop.org/archive/mesa-26.1.7.tar.xz
03458f7d5bd20fe185a1c62ec122ca10  mesa-add_xdemos-5.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/mesa-add_xdemos-5.patch
6bbd3674ecba1340b08c9180afef1829  lxml-6.1.1.tar.gz  https://files.pythonhosted.org/packages/source/l/lxml/lxml-6.1.1.tar.gz
e759b258617a912acce630de3fa43957  itstool-2.0.7.tar.gz  https://github.com/itstool/itstool/archive/2.0.7/itstool-2.0.7.tar.gz
34e3b6b1c50f12b0c8cc2a2ddf2f35c0  itstool-2.0.7-lxml-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/itstool-2.0.7-lxml-1.patch
f6d3756a80cb1ff99714e510cf4ce13d  libfyaml-0.9.6.tar.gz  https://github.com/pantoniou/libfyaml/releases/download/v0.9.6/libfyaml-0.9.6.tar.gz
83f87e2ce1fd6b34b25e7f5e1443293c  libxmlb-0.3.29.tar.xz  https://github.com/hughsie/libxmlb/releases/download/0.3.29/libxmlb-0.3.29.tar.xz
4a400f0264a19329c7f95f69e098744a  docbook-xsl-1.79.2.tar.bz2  https://github.com/docbook/xslt10-stylesheets/releases/download/release/1.79.2/docbook-xsl-1.79.2.tar.bz2
8457bd6ee6b06fbc6dc540e1b096f766  docbook-xsl-1.79.2-stack_fix-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/docbook-xsl-1.79.2-stack_fix-1.patch
cc07d222289ec963be208c3757bde6a9  AppStream-1.1.6.tar.xz  https://www.freedesktop.org/software/appstream/releases/AppStream-1.1.6.tar.xz
4c3b06ce2979f2a9f0a35093e501d8bb  sassc-3.6.2.tar.gz  https://github.com/sass/sassc/archive/3.6.2/sassc-3.6.2.tar.gz
afda97284d75a030cabadf5b9f998a3b  libsass-3.6.6.tar.gz  https://github.com/sass/libsass/archive/3.6.6/libsass-3.6.6.tar.gz
a7e9c57bec541b5032ae02f969d19fe5  libadwaita-1.9.3.tar.xz  https://download.gnome.org/sources/libadwaita/1.9/libadwaita-1.9.3.tar.xz
7e790e024bc678ad1b4431b0350679e9  cbindgen-0.29.4.tar.gz  https://github.com/mozilla/cbindgen/archive/v0.29.4/cbindgen-0.29.4.tar.gz
c2eb4ac79de8b34cb3353272bea1cbd3  firefox-140.14.0esr.source.tar.xz  https://archive.mozilla.org/pub/firefox/releases/140.14.0esr/source/firefox-140.14.0esr.source.tar.xz
92417e79a74fdb6c4da4a772286b55ab  spidermonkey-140.14.0-python_3.14_fixes-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/spidermonkey-140.14.0-python_3.14_fixes-1.patch
a2a65ea450b8f469c667128848ffebfc  tiff-4.7.2.tar.gz  https://download.osgeo.org/libtiff/tiff-4.7.2.tar.gz
32968d1180d29903e70cd3f7fc38470b  SDL3-3.4.14.tar.gz  https://www.libsdl.org/release/SDL3-3.4.14.tar.gz
e5b935183c39a7e346bcfe6553b29b12  SDL3-3.4.14-upstream_fixes-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/SDL3-3.4.14-upstream_fixes-1.patch
ba9179f09652a6395b3673e4ce8c473b  sdl2-compat-2.32.70.tar.gz  https://www.libsdl.org/release/sdl2-compat-2.32.70.tar.gz
cceb6447180f961473b181c9ef38b630  libwebp-1.6.0.tar.gz  https://storage.googleapis.com/downloads.webmproject.org/releases/webp/libwebp-1.6.0.tar.gz
6160de075bb5191e482bc0f024b375e4  openjpeg-2.5.4.tar.gz  https://github.com/uclouvain/openjpeg/archive/v2.5.4/openjpeg-2.5.4.tar.gz
8f4fd877f03cef92dce10c5e16867f2f  ruby-4.0.6.tar.xz  https://cache.ruby-lang.org/pub/ruby/4.0/ruby-4.0.6.tar.xz
b225312c110cd2600ca7166bd0419751  unifdef-2.12.tar.gz  https://dotat.at/prog/unifdef/unifdef-2.12.tar.gz
bc3f30321db5d44f112ab66084421225  aspell-0.60.8.2.tar.gz  https://ftpmirror.gnu.org/aspell/aspell-0.60.8.2.tar.gz
5968764e9c3691c30e656a6df751249f  aspell6-en-2020.12.07-0.tar.bz2  https://ftpmirror.gnu.org/aspell/dict/en/aspell6-en-2020.12.07-0.tar.bz2
b06fe4ea79687202ec58ce58bd4f5867  enchant-2.8.19.tar.gz  https://github.com/rrthomas/enchant/releases/download/v2.8.19/enchant-2.8.19.tar.gz
af9b8fdb97f436a76b73425ed16b6239  dav1d-1.5.4.tar.gz  https://code.videolan.org/videolan/dav1d/-/archive/1.5.4/dav1d-1.5.4.tar.gz
10007cf6a4d1cb7304146161e5ebf4da  libavif-1.4.2.tar.gz  https://github.com/AOMediaCodec/libavif/archive/v1.4.2/libavif-1.4.2.tar.gz
1a7b7a5f82653163495e82f7c9da7a36  xdg-dbus-proxy-0.1.8.tar.xz  https://github.com/flatpak/xdg-dbus-proxy/releases/download/0.1.8/xdg-dbus-proxy-0.1.8.tar.xz
84bddd5381f3a518c7caac66ad98646e  webkitgtk-2.52.5.tar.xz  https://webkitgtk.org/releases/webkitgtk-2.52.5.tar.xz
a8a8a3de136df18dbe87b47c174e7c16  abseil-cpp-20260526.0.tar.gz  https://github.com/abseil/abseil-cpp/releases/download/20260526.0/abseil-cpp-20260526.0.tar.gz
8d1f93c3aa115cd14ab4dc00a93567c5  protobuf-35.1.tar.gz  https://github.com/protocolbuffers/protobuf/releases/download/v35.1/protobuf-35.1.tar.gz
0612ee47cccaaf4ad1c4f0c8bdc13abf  protobuf-c-1.5.2.tar.gz  https://github.com/protobuf-c/protobuf-c/releases/download/v1.5.2/protobuf-c-1.5.2.tar.gz
a517a5fd7b3ebf5cea7d3528ca7462a8  protobuf-c-1.5.2-protobuf34_fix-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/protobuf-c-1.5.2-protobuf34_fix-1.patch
0c3c871158cc9af694f1f7d2b799ffd8  nspr-4.40.tar.gz  https://archive.mozilla.org/pub/nspr/releases/v4.40/src/nspr-4.40.tar.gz
0ca322cec564a53ac5a59ce130d96f46  nss-3.126.tar.gz  https://archive.mozilla.org/pub/security/nss/releases/NSS_3_126_RTM/src/nss-3.126.tar.gz
f8a7ce473bd61792ef182cf0fb2d359a  nss-standalone-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/nss-standalone-1.patch
c0c6982525958a0376a3cb5bfbee14a0  inih-r62.tar.gz  https://github.com/benhoyt/inih/archive/r62/inih-r62.tar.gz
3f3b2d9c3e73880ea8e6bd78c67ea56a  exiv2-0.28.8.tar.gz  https://github.com/Exiv2/exiv2/archive/v0.28.8/exiv2-0.28.8.tar.gz
01f7ba6534c21e1b49dc9f69524bf5e4  boost-1.92.0-b2-nodocs.tar.xz  https://github.com/boostorg/boost/releases/download/boost-1.92.0/boost-1.92.0-b2-nodocs.tar.xz
f955e63dbd7b91c016f802c678e0e773  exempi-2.6.6.tar.xz  https://libopenraw.freedesktop.org/download/exempi-2.6.6.tar.xz
d9aeb9dac0ca97acbaae96c35af4013b  libass-0.17.5.tar.xz  https://github.com/libass/libass/releases/download/0.17.5/libass-0.17.5.tar.xz
f43e593991caefdce509ad837d3301bd  fdk-aac-2.0.3.tar.gz  https://downloads.sourceforge.net/opencore-amr/fdk-aac-2.0.3.tar.gz
a4adb6f7d2644043765885e54abc3955  x264-20250815.tar.xz  https://anduin.linuxfromscratch.org/BLFS/x264/x264-20250815.tar.xz
3ed2aab5ce5d18a3c5e0d22d8ca3fadb  ffmpeg-9.0.1.tar.xz  https://ffmpeg.org/releases/ffmpeg-9.0.1.tar.xz
e1972cc809fe72a8b8a711c8896ffa41  ffmpeg-9.0.1-chromium_method-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/ffmpeg-9.0.1-chromium_method-1.patch
d659a750d1be6330105de54eb3bf627a  libexif-0.6.26.tar.bz2  https://github.com/libexif/libexif/releases/download/v0.6.26/libexif-0.6.26.tar.bz2
0527ac7c8c405445e96a5baa6019a0c3  libgxps-0.3.2.tar.xz  https://download.gnome.org/sources/libgxps/0.3/libgxps-0.3.2.tar.xz
58448073da13a22e878adfb22a988d4d  gpgme-2.1.2.tar.bz2  https://www.gnupg.org/ftp/gcrypt/gpgme/gpgme-2.1.2.tar.bz2
f3252524ba34c6a42455f30e226de1f5  gpgmepp-2.1.0.tar.xz  https://www.gnupg.org/ftp/gcrypt/gpgmepp/gpgmepp-2.1.0.tar.xz
0c7953c55c449f20d97adbe355bcf49d  poppler-26.08.0.tar.xz  https://poppler.freedesktop.org/poppler-26.08.0.tar.xz
af586a91ff6d4093a6e7e283dfab5f7f  libhandy-1.8.3.tar.xz  https://download.gnome.org/sources/libhandy/1.8/libhandy-1.8.3.tar.xz
96b2ac7e1300c02a8e62f56048e27033  blueprint-compiler-0.22.2.tar.xz  https://download.gnome.org/sources/blueprint-compiler/0.22/blueprint-compiler-0.22.2.tar.xz
d9224a846ad1ed964d07e1ebb48d4458  glycin-2.1.5.tar.xz  https://download.gnome.org/sources/glycin/2.1/glycin-2.1.5.tar.xz
f0f994bdc36fdfe9b31e3655b8071599  libcloudproviders-0.3.6.tar.xz  https://download.gnome.org/sources/libcloudproviders/0.3/libcloudproviders-0.3.6.tar.xz
e5c2b38c6a79a047b93cb0c9510bd91f  libmbim-1.34.0.tar.gz  https://gitlab.freedesktop.org/mobile-broadband/libmbim/-/archive/1.34.0/libmbim-1.34.0.tar.gz
4ed2c13150611007f56f84b896449d46  libqmi-1.38.0.tar.gz  https://gitlab.freedesktop.org/mobile-broadband/libqmi/-/archive/1.38.0/libqmi-1.38.0.tar.gz
b72860c54670f362e947edba160fa98e  ModemManager-1.24.2.tar.gz  https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/archive/1.24.2/ModemManager-1.24.2.tar.gz
b40de9b467b79d0d4fad7b40dea21e04  geoclue-2.8.2.tar.bz2  https://gitlab.freedesktop.org/geoclue/geoclue/-/archive/2.8.2/geoclue-2.8.2.tar.bz2
83baa1eb388d506b670d13a8a18ff224  libwacom-2.19.1.tar.xz  https://github.com/linuxwacom/libwacom/releases/download/libwacom-2.19.1/libwacom-2.19.1.tar.xz
354a3227334991ea4e924843c144bd82  libgusb-0.4.9.tar.xz  https://github.com/hughsie/libgusb/releases/download/0.4.9/libgusb-0.4.9.tar.xz
4d17dea7fe5460c2ea16aee64dca2ecb  colord-1.4.8.tar.xz  https://www.freedesktop.org/software/colord/releases/colord-1.4.8.tar.xz
556f2642cdcd005749bd4c08bc621c37  xmlto-0.0.29.tar.gz  https://pagure.io/xmlto/archive/0.0.29/xmlto-0.0.29.tar.gz
faedd64b8e3cb87ae41197340cc3016a  lynx2.9.3.tar.bz2  https://invisible-mirror.net/archives/lynx/tarballs/lynx2.9.3.tar.bz2
4c72585a98ba8f775cb9e72b066cc0df  xdg-utils-v1.2.1.tar.gz  https://gitlab.freedesktop.org/xdg/xdg-utils/-/archive/v1.2.1/xdg-utils-v1.2.1.tar.gz
06b7a3921812988cdb3198ff74ae381d  cups-2.4.19-source.tar.gz  https://github.com/OpenPrinting/cups/releases/download/v2.4.19/cups-2.4.19-source.tar.gz
9e987b203c535d3c7829e1daefb85e98  ghostscript-10.07.1.tar.xz  https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs10071/ghostscript-10.07.1.tar.xz
ca8361b5b6a64b07795b41bd24f6a23e  freeglut-3.8.0.tar.gz  https://downloads.sourceforge.net/freeglut/freeglut-3.8.0.tar.gz
d10eb7e1ef0f4a44f5c14a29b9d6f906  mupdf-1.26.12-source.tar.gz  https://www.mupdf.com/downloads/archive/mupdf-1.26.12-source.tar.gz
21d128da7e16b8035e5eab0676c7496d  pdfio-1.6.4.tar.gz  https://github.com/michaelrsweet/pdfio/releases/download/v1.6.4/pdfio-1.6.4.tar.gz
d3156920305cafe5b554dcf36cf3cfe7  qpdf-12.4.0.tar.gz  https://github.com/qpdf/qpdf/releases/download/v12.4.0/qpdf-12.4.0.tar.gz
1e3144c242e7ddcee112d41c79266885  libcupsfilters-2.1.1.tar.xz  https://github.com/OpenPrinting/libcupsfilters/releases/download/2.1.1/libcupsfilters-2.1.1.tar.xz
65accc86f9956a1160937b14e0f516a6  libppd-2.1.1.tar.xz  https://github.com/OpenPrinting/libppd/releases/download/2.1.1/libppd-2.1.1.tar.xz
b40d0f135af414666e1c3917983a1bb3  cups-filters-2.0.1.tar.xz  https://github.com/OpenPrinting/cups-filters/releases/download/2.0.1/cups-filters-2.0.1.tar.xz
fcf57b9d57531347d7b5f35c92348ab2  cups-filters-2.0.1-security_fix-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/cups-filters-2.0.1-security_fix-1.patch
9d486750569e7025e5d0afdcc509b93c  libndp-1.9.tar.gz  http://libndp.org/files/libndp-1.9.tar.gz
69015c8300088373eb65ffcc6ed4db8c  slang-2.3.3.tar.bz2  https://www.jedsoft.org/releases/slang/slang-2.3.3.tar.bz2
cca66ed1d8774fb9e3f6a33525de416d  newt-0.52.25.tar.gz  https://releases.pagure.org/newt/newt-0.52.25.tar.gz
7b06b1dd7b56adffc1dbbf3d04bedf8e  NetworkManager-1.58.1.tar.xz  https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/releases/1.58.1/downloads/NetworkManager-1.58.1.tar.xz
71c7ce674fea1fae8f1368a7fcb6ff43  libnma-1.10.6.tar.xz  https://download.gnome.org/sources/libnma/1.10/libnma-1.10.6.tar.xz
d436740c06e42af421384f16b2a9a0a7  colord-gtk-0.3.1.tar.xz  https://www.freedesktop.org/software/colord/releases/colord-gtk-0.3.1.tar.xz
e8ea2b86de774fc09fdd0f2829680b19  cracklib-2.10.3.tar.xz  https://github.com/cracklib/cracklib/releases/download/v2.10.3/cracklib-2.10.3.tar.xz
f27804022dbf2682a7f7c353317f9a53  cracklib-words-2.10.3.xz  https://github.com/cracklib/cracklib/releases/download/v2.10.3/cracklib-words-2.10.3.xz
6b70e355269aef0b9ddb2b9d17936f21  libpwquality-1.4.5.tar.bz2  https://github.com/libpwquality/libpwquality/releases/download/libpwquality-1.4.5/libpwquality-1.4.5.tar.bz2
42472b11771d074329e0cc776d2eb5fd  krb5-1.22.2.tar.gz  https://kerberos.org/dist/krb5/1.22/krb5-1.22.2.tar.gz
53ebe03fd1c1f47b86378d9f70567f6f  mitkrb-1.22.2-upstream_fix-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/mitkrb-1.22.2-upstream_fix-1.patch
88a0da655410a42c240c1f645dcbd4c6  mitkrb-1.22.2-security_fix-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/mitkrb-1.22.2-security_fix-1.patch
44154a524f299ef609b5d8b57aff1132  mitkrb-1.22.2-openssl_4_fixes-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/mitkrb-1.22.2-openssl_4_fixes-1.patch
69584d5b0f0304bb2a23cffcd982c5de  Parse-Yapp-1.21.tar.gz  https://www.cpan.org/authors/id/W/WB/WBRASWELL/Parse-Yapp-1.21.tar.gz
bf908de360308d909e9cc469402ff2ef  rpcsvc-proto-1.4.4.tar.xz  https://github.com/thkukuk/rpcsvc-proto/releases/download/v1.4.4/rpcsvc-proto-1.4.4.tar.xz
d78dc70210ed2052fe1f97cf3fd3ed72  jansson-2.15.1.tar.bz2  https://github.com/akheron/jansson/releases/download/v2.15.1/jansson-2.15.1.tar.bz2
7b5ede4bc9fe86378e7fb6975f1f1469  samba-4.24.6.tar.gz  https://download.samba.org/pub/samba/stable/samba-4.24.6.tar.gz
6fade22d3875b3ff480e26058571b534  bolt-0.9.11.tar.gz  https://gitlab.freedesktop.org/bolt/bolt/-/archive/0.9.11/bolt-0.9.11.tar.gz
08186470213bdba5a4e58d322368f31d  libei-1.6.0.tar.bz2  https://gitlab.freedesktop.org/libinput/libei/-/archive/1.6.0/libei-1.6.0.tar.bz2
f84a91c4d3aee2b18b1864fe2bbe78c3  xwayland-24.1.13.tar.xz  https://www.x.org/pub/individual/xserver/xwayland-24.1.13.tar.xz
b72dbed7159cbeff972e9a20ddcc7388  power-profiles-daemon-0.30.tar.gz  https://gitlab.freedesktop.org/upower/power-profiles-daemon/-/archive/0.30/power-profiles-daemon-0.30.tar.gz
bf84143905a6a903dbd4d4b911a2a2b8  gpm-1.20.7.tar.bz2  https://anduin.linuxfromscratch.org/BLFS/gpm/gpm-1.20.7.tar.bz2
7f7d72b794c44c60afc122aca70838e0  gpm-1.20.7-consolidated-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/gpm-1.20.7-consolidated-1.patch
d9978705320563da2a8353cfbe6825c3  gpm-1.20.7-gcc15_fixes-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/gpm-1.20.7-gcc15_fixes-1.patch
f9112ca215807fe65eecd583d8f180cc  libnl-3.12.0.tar.gz  https://github.com/thom311/libnl/releases/download/libnl3_12_0/libnl-3.12.0.tar.gz
3f1af56655ebca941d2035358331bbc9  wpa_supplicant-2.12.tar.gz  https://w1.fi/releases/wpa_supplicant-2.12.tar.gz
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
done < md5sums.stage7
[ -z "$missing" ] || { echo "could not get:$missing"; exit 1; }
cut -d' ' -f1-3 md5sums.stage7 | md5sum -c
