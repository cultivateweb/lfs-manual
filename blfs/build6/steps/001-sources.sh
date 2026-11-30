# BLFS sources of this stage go to /sources/blfs. The LFS system downloads them itself, with the
# wget it got in stage 1, and checks each file against the MD5 sum the book gives on its page.
# A file that does not come from the address on its page, or comes with another MD5 sum, is taken
# from the BLFS package server, as the book says (MIRROR in gen_blfs.py). A file already here is
# kept only if its MD5 sum is right.
# libaio-0.3.113.tar.gz is gone from the address on its page:
#   https://releases.pagure.org/libaio/libaio-0.3.113.tar.gz
# It comes from the BLFS package server instead, as the book says (MOVED in gen_blfs.py).
mkdir -pv /sources/blfs
cd /sources/blfs
cat > md5sums.stage6 << "EOF"
c89a8c6825cb64c527d5c1c0fb36f245  libgpg-error-1.61.tar.bz2  https://www.gnupg.org/ftp/gcrypt/libgpg-error/libgpg-error-1.61.tar.bz2
4e98430cfc16d842a7231026c32418da  libgcrypt-1.12.2.tar.bz2  https://www.gnupg.org/ftp/gcrypt/libgcrypt/libgcrypt-1.12.2.tar.bz2
c6f1bf4bd2aaa79cd1635dcc070ba51a  libassuan-3.0.2.tar.bz2  https://www.gnupg.org/ftp/gcrypt/libassuan/libassuan-3.0.2.tar.bz2
182951961170c12f6569454717a1383a  libksba-1.8.0.tar.bz2  https://www.gnupg.org/ftp/gcrypt/libksba/libksba-1.8.0.tar.bz2
cb4fc0402be5ba67544e499cb2c1a74d  npth-1.8.tar.bz2  https://www.gnupg.org/ftp/gcrypt/npth/npth-1.8.tar.bz2
f060b9e036cd5d998b7b3ca1498d7715  openldap-LMDB_1.0.1.tar.bz2  https://git.openldap.org/openldap/openldap/-/archive/LMDB_1.0.1/openldap-LMDB_1.0.1.tar.bz2
6f228a692516f5318a64505b46966cfa  cyrus-sasl-2.1.28.tar.gz  https://github.com/cyrusimap/cyrus-sasl/releases/download/cyrus-sasl-2.1.28/cyrus-sasl-2.1.28.tar.gz
da0738b361948fd1a0e54cbfb0feb807  cyrus-sasl-2.1.28-gcc15_fixes-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/cyrus-sasl-2.1.28-gcc15_fixes-1.patch
fcb40191baba83c1f237d79f85835283  openldap-2.7.0.tgz  https://www.openldap.org/software/download/OpenLDAP/openldap-release/openldap-2.7.0.tgz
587586dc8241c2469fd88f8d8da15641  openldap-2.7.0-consolidated-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/openldap-2.7.0-consolidated-1.patch
59a65644180ac2a43a1235d698515b36  pinentry-1.3.3.tar.bz2  https://www.gnupg.org/ftp/gcrypt/pinentry/pinentry-1.3.3.tar.bz2
39311d55044c9548b5eb8f53466a86b5  gnupg-2.5.21.tar.bz2  https://www.gnupg.org/ftp/gcrypt/gnupg/gnupg-2.5.21.tar.bz2
169e3c507b5a5c26e9af492412070b81  graphene-1.10.8.tar.xz  https://download.gnome.org/sources/graphene/1.10/graphene-1.10.8.tar.xz
fc7c3b4104e88df7dea34af4314b9d12  pycairo-1.29.1.tar.gz  https://github.com/pygobject/pycairo/releases/download/v1.29.1/pycairo-1.29.1.tar.gz
7fe8fa9ff801a010eca0f0c79f59232b  pygobject-3.56.3.tar.gz  https://download.gnome.org/sources/pygobject/3.56/pygobject-3.56.3.tar.gz
b304bbe8ab63373924a744eac9ebc652  cdparanoia-III-10.2.src.tgz  https://downloads.xiph.org/releases/cdparanoia/cdparanoia-III-10.2.src.tgz
4d6a164f760b59c2f0d82d0997dbdce1  cdparanoia-III-10.2-gcc_fixes-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/cdparanoia-III-10.2-gcc_fixes-1.patch
cd0b2bd13e8196d5bfb20459c12a5d9b  gst-plugins-base-1.28.6.tar.xz  https://gstreamer.freedesktop.org/src/gst-plugins-base/gst-plugins-base-1.28.6.tar.xz
bfd662e9180dabad03bae95292b38a50  libdvdread-7.1.1.tar.xz  https://get.videolan.org/libdvdread/7.1.1/libdvdread-7.1.1.tar.xz
e9e9f137cdd52828abc0c61b727ea579  libdvdnav-7.0.0.tar.xz  https://get.videolan.org/libdvdnav/7.0.0/libdvdnav-7.0.0.tar.xz
6de86c7c9d47963108c52a51af9ac191  libva-2.24.1.tar.gz  https://github.com/intel/libva/archive/2.24.1/libva-2.24.1.tar.gz
a40beb25d550ed1ddf26aa372f2dca42  SVT-AV1-v4.2.0.tar.gz  https://gitlab.com/AOMediaCodec/SVT-AV1/-/archive/v4.2.0/SVT-AV1-v4.2.0.tar.gz
6e8732dea92b6e65fc4ee75528ab0524  soundtouch-2.4.1.tar.gz  https://www.surina.net/soundtouch/soundtouch-2.4.1.tar.gz
cdc3c30609d2d235d9322a676a5d4474  gst-plugins-bad-1.28.6.tar.xz  https://gstreamer.freedesktop.org/src/gst-plugins-bad/gst-plugins-bad-1.28.6.tar.xz
085dd07d487c165c0ca7713d726eb6de  SPIRV-Headers-vulkan-sdk-1.4.357.0.tar.gz  https://github.com/KhronosGroup/SPIRV-Headers/archive/vulkan-sdk-1.4.357.0/SPIRV-Headers-vulkan-sdk-1.4.357.0.tar.gz
c357eec1e33bc95e650aa4c8efdd3b13  SPIRV-Tools-vulkan-sdk-1.4.357.0.tar.gz  https://github.com/KhronosGroup/SPIRV-Tools/archive/vulkan-sdk-1.4.357.0/SPIRV-Tools-vulkan-sdk-1.4.357.0.tar.gz
79e949d6d50cc167e7d5307afb04c41a  glslang-16.5.0.tar.gz  https://github.com/KhronosGroup/glslang/archive/16.5.0/glslang-16.5.0.tar.gz
5ce02d42b02a77e6165dbc476d1a334c  shaderc-2026.3.tar.gz  https://github.com/google/shaderc/archive/v2026.3/shaderc-2026.3.tar.gz
64a23bb12e95a2017004d72569132929  Vulkan-Headers-vulkan-sdk-1.4.357.0.tar.gz  https://github.com/KhronosGroup/Vulkan-Headers/archive/vulkan-sdk-1.4.357.0/Vulkan-Headers-vulkan-sdk-1.4.357.0.tar.gz
ce35f16bee47e9faf0a50d682a2db77d  Vulkan-Loader-vulkan-sdk-1.4.357.0.tar.gz  https://github.com/KhronosGroup/Vulkan-Loader/archive/vulkan-sdk-1.4.357.0/Vulkan-Loader-vulkan-sdk-1.4.357.0.tar.gz
1a3ea044abc823e2db8c6041e5adcc4f  mesa-26.1.7.tar.xz  https://mesa.freedesktop.org/archive/mesa-26.1.7.tar.xz
03458f7d5bd20fe185a1c62ec122ca10  mesa-add_xdemos-5.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/mesa-add_xdemos-5.patch
2420b9b289937c1c9f97332470db1889  gtk-4.22.4.tar.xz  https://download.gnome.org/sources/gtk/4.22/gtk-4.22.4.tar.xz
0bb45bcf74338b00efeec121fff27367  flac-1.5.0.tar.xz  https://github.com/xiph/flac/releases/download/1.5.0/flac-1.5.0.tar.xz
83e260acbe4389b54fe08e0bdbf7cddb  lame-3.100.tar.gz  https://downloads.sourceforge.net/lame/lame-3.100.tar.gz
405e6c058723217a1307ba8415615f9d  glib-networking-2.80.1.tar.xz  https://download.gnome.org/sources/glib-networking/2.80/glib-networking-2.80.1.tar.xz
9e07742595800ecf301eafb52300dd89  libsoup-3.6.6.tar.xz  https://download.gnome.org/sources/libsoup/3.6/libsoup-3.6.6.tar.xz
eaf8f3e766363dc4f1d9396ff4f3323f  libsoup-3.6.6-upstream_fixes-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/libsoup-3.6.6-upstream_fixes-1.patch
60140cb2637634e4f4e68c2e98c6a07b  which-2.25.tar.gz  https://ftpmirror.gnu.org/which/which-2.25.tar.gz
fb51551487ecfdec93f3d243b7fb1a67  libvpx-1.16.0.tar.gz  https://github.com/webmproject/libvpx/archive/v1.16.0/libvpx-1.16.0.tar.gz
eebee0a95e077264e7a1f7b1afb024fd  libvpx-1.16.0-security_fix-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/libvpx-1.16.0-security_fix-1.patch
46ceab9bfb0f04e739f010b88de5943d  mpg123-1.33.7.tar.bz2  https://downloads.sourceforge.net/mpg123/mpg123-1.33.7.tar.bz2
67cafc438c430aa74eeb605eef670886  opus-1.6.1.tar.gz  https://downloads.xiph.org/releases/opus/opus-1.6.1.tar.gz
04e2e6f726da7c5dc87f8cf72f250d04  libsndfile-1.2.2.tar.xz  https://github.com/libsndfile/libsndfile/releases/download/1.2.2/libsndfile-1.2.2.tar.xz
fe7bf610883ff202092b92c72fe0fe3e  speex-1.2.1.tar.gz  https://downloads.xiph.org/releases/speex/speex-1.2.1.tar.gz
e6eb5ddef743a362c8018f260b91dca5  speexdsp-1.2.1.tar.gz  https://downloads.xiph.org/releases/speex/speexdsp-1.2.1.tar.gz
c4a3596a26ff4b9dcd0c394dd1d4f8ee  pulseaudio-17.0.tar.xz  https://www.freedesktop.org/software/pulseaudio/releases/pulseaudio-17.0.tar.xz
d84c17388909e98e7f7d81bb2717327c  gst-plugins-good-1.28.6.tar.xz  https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-1.28.6.tar.xz
43c6f6cd2c1368d916f6fb080eb39cbb  fuse-3.18.2.tar.gz  https://github.com/libfuse/libfuse/releases/download/fuse-3.18.2/fuse-3.18.2.tar.gz
95c3d5dd56d4ada808480739889b75bc  json-glib-1.10.8.tar.xz  https://download.gnome.org/sources/json-glib/1.10/json-glib-1.10.8.tar.xz
9896781cc82bad3b9a2c6c1ee8177347  libical-4.0.5.tar.gz  https://github.com/libical/libical/releases/download/v4.0.5/libical-4.0.5.tar.gz
6c6f8445ec3d2fa3cc570a671ccea9fa  bluez-5.87.tar.xz  https://www.kernel.org/pub/linux/bluetooth/bluez-5.87.tar.xz
f3f1a4e69249241801bc8ddd6050de23  sbc-2.2.tar.xz  https://www.kernel.org/pub/linux/bluetooth/sbc-2.2.tar.xz
c484b0320a757bd08a785cad7b32147a  v4l-utils-1.32.0.tar.xz  https://www.linuxtv.org/downloads/v4l-utils/v4l-utils-1.32.0.tar.xz
9ae75812a76951c93210a26272c90ef3  pipewire-1.6.8.tar.bz2  https://gitlab.freedesktop.org/pipewire/pipewire/-/archive/1.6.8/pipewire-1.6.8.tar.bz2
81cf5265b8634967d8a7480d238168ce  lua-5.4.8.tar.gz  https://www.lua.org/ftp/lua-5.4.8.tar.gz
dd9bafa25310f188f711b2670275e0cc  lua-5.4.8-shared_library-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/lua-5.4.8-shared_library-1.patch
dba978afa67ba317d99ef03285ad4733  wireplumber-0.5.15.tar.bz2  https://gitlab.freedesktop.org/pipewire/wireplumber/-/archive/0.5.15/wireplumber-0.5.15.tar.bz2
edfbfffe55a35920a303404b6c5d49a0  xdg-desktop-portal-1.22.1.tar.xz  https://github.com/flatpak/xdg-desktop-portal/releases/download/1.22.1/xdg-desktop-portal-1.22.1.tar.xz
d99550c41db721f4a7f302bd95eef5c2  gnome-desktop-44.5.tar.xz  https://download.gnome.org/sources/gnome-desktop/44/gnome-desktop-44.5.tar.xz
2d6e2ad2953c386a1db11618fa3803b0  xdg-desktop-portal-gtk-1.15.3.tar.xz  https://github.com/flatpak/xdg-desktop-portal-gtk/releases/download/1.15.3/xdg-desktop-portal-gtk-1.15.3.tar.xz
7a938a802a3c17df441fbd0358866e99  libsecret-0.21.7.tar.xz  https://download.gnome.org/sources/libsecret/0.21/libsecret-0.21.7.tar.xz
40a754ba44d5e95e4d07656d6302900c  gcr-3.41.2.tar.xz  https://download.gnome.org/sources/gcr/3.41/gcr-3.41.2.tar.xz
406fb764c664de580a091527af059750  gnome-keyring-50.0.tar.xz  https://download.gnome.org/sources/gnome-keyring/50/gnome-keyring-50.0.tar.xz
01da4445b5b16801c6dcc7d8945b4cc4  gcr-4.4.0.1.tar.xz  https://download.gnome.org/sources/gcr/4.4/gcr-4.4.0.1.tar.xz
aa7629e8f73662a762f64c444b901055  libcdio-2.1.0.tar.bz2  https://ftpmirror.gnu.org/libcdio/libcdio-2.1.0.tar.bz2
02af739e2f0c33cb4fd9480bab690548  libcdio-paranoia-10.2+2.0.2.tar.bz2  https://ftpmirror.gnu.org/libcdio/libcdio-paranoia-10.2+2.0.2.tar.bz2
7d5be185f20eeaae15e267419950aaf7  libaio-0.3.113.tar.gz  https://ftp.osuosl.org/pub/blfs/conglomeration/libaio/libaio-0.3.113.tar.gz
1cfc17fcbdc5103492b4504c5ddaa274  LVM2.2.03.42.tgz  https://sourceware.org/ftp/lvm2/LVM2.2.03.42.tgz
eaa2135fddb6eb03f2c87ee1823e5a78  popt-1.19.tar.gz  https://ftp.osuosl.org/pub/rpm/popt/releases/popt-1.x/popt-1.19.tar.gz
a9a19068e4db32f77c0ab95c378ab290  cryptsetup-2.8.7.tar.xz  https://www.kernel.org/pub/linux/utils/cryptsetup/v2.8/cryptsetup-2.8.7.tar.xz
6b70b2b381c1b6d9adfaf66d5d3e7c00  keyutils-1.6.3.tar.gz  https://git.kernel.org/pub/scm/linux/kernel/git/dhowells/keyutils.git/snapshot/keyutils-1.6.3.tar.gz
53afe2b155c36f658e121fe6def33e77  libatasmart-0.19.tar.xz  https://0pointer.de/public/libatasmart-0.19.tar.xz
c762d0a00d6cfc9de003e02d5072b26a  pathspec-1.1.1.tar.gz  https://files.pythonhosted.org/packages/source/p/pathspec/pathspec-1.1.1.tar.gz
4379f311792d41c845f9b86975b1be18  vcs_versioning-2.2.4.tar.gz  https://files.pythonhosted.org/packages/source/v/vcs_versioning/vcs_versioning-2.2.4.tar.gz
fc7dfeae0b61636e3705547acc9f3276  setuptools_scm-10.1.2.tar.gz  https://files.pythonhosted.org/packages/source/s/setuptools_scm/setuptools_scm-10.1.2.tar.gz
54391218af778acb006c2d915085d469  pluggy-1.6.0.tar.gz  https://files.pythonhosted.org/packages/source/p/pluggy/pluggy-1.6.0.tar.gz
6c4fb726467b1e270892f51c54c392ba  poetry_core-2.4.1.tar.gz  https://files.pythonhosted.org/packages/source/p/poetry_core/poetry_core-2.4.1.tar.gz
8e5245fd4099c9a6f99774b24a4591ae  tomlkit-0.15.1.tar.gz  https://files.pythonhosted.org/packages/source/t/tomlkit/tomlkit-0.15.1.tar.gz
fb231b2e9492a5d34fb9bec0250f0f55  trove_classifiers-2026.6.1.19.tar.gz  https://files.pythonhosted.org/packages/source/t/trove_classifiers/trove_classifiers-2026.6.1.19.tar.gz
e5870c28ce4403c12b3d9a4a4f8866fe  hatchling-1.32.0.tar.gz  https://files.pythonhosted.org/packages/source/h/hatchling/hatchling-1.32.0.tar.gz
358297d0a1db8e4beff8eebc0620960e  pygments-2.20.0.tar.gz  https://files.pythonhosted.org/packages/source/P/Pygments/pygments-2.20.0.tar.gz
5314b773b20d1f3acdf3b2bf0c92549f  libbytesize-2.12.tar.gz  https://github.com/storaged-project/libbytesize/releases/download/2.12/libbytesize-2.12.tar.gz
a6554fb50022d762021fc1e949e01520  libnvme-1.16.2.tar.gz  https://github.com/linux-nvme/libnvme/archive/v1.16.2/libnvme-1.16.2.tar.gz
68448042ea0a2073098fc4ae37b01cbf  libblockdev-3.5.0.tar.gz  https://github.com/storaged-project/libblockdev/releases/download/3.5.0/libblockdev-3.5.0.tar.gz
9e8e8c7f43257bc501b4896f43db9eb8  udisks-2.11.2.tar.bz2  https://github.com/storaged-project/udisks/releases/download/udisks-2.11.2/udisks-2.11.2.tar.bz2
467f7d017234e5aab24d8e0a4e09deff  gvfs-1.60.2.tar.xz  https://download.gnome.org/sources/gvfs/1.60/gvfs-1.60.2.tar.xz
34c8e0af77ea3894db7e3d164998f9bf  thunar-volman-4.20.0.tar.bz2  https://archive.xfce.org/src/xfce/thunar-volman/4.20/thunar-volman-4.20.0.tar.bz2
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
done < md5sums.stage6
[ -z "$missing" ] || { echo "could not get:$missing"; exit 1; }
cut -d' ' -f1-3 md5sums.stage6 | md5sum -c
