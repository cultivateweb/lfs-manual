# BLFS sources of this stage go to /sources/blfs inside the LFS system. Each file is checked
# against the MD5 sum the book gives on its page.
# A file that does not come from the address on its page, or comes with another MD5 sum, is taken
# from the BLFS package server, as the book says (MIRROR in gen_blfs.py). A file already here is
# kept only if its MD5 sum is right.
mkdir -pv $LFS/sources/blfs
cd $LFS/sources/blfs
cat > md5sums.stage1 << "EOF"
e033195d90d0803063f3fecc77148124  libunistring-1.4.2.tar.xz  https://ftpmirror.gnu.org/libunistring/libunistring-1.4.2.tar.xz
a8e113e040d57a523684e141970eea7a  libidn2-2.3.8.tar.gz  https://ftpmirror.gnu.org/libidn/libidn2-2.3.8.tar.gz
596df43f3c2a8f1d4a677b032ccbc820  libpsl-0.23.3.tar.gz  https://github.com/rockdaboot/libpsl/releases/download/0.23.3/libpsl-0.23.3.tar.gz
2ee1d9f3aa66f1e308c46a283aa9a8c2  libtasn1-4.21.0.tar.gz  https://ftpmirror.gnu.org/libtasn1/libtasn1-4.21.0.tar.gz
308306e889850bff08fae74ae7897a21  p11-kit-0.26.5.tar.xz  https://github.com/p11-glue/p11-kit/releases/download/0.26.5/p11-kit-0.26.5.tar.xz
bf9cea2d24fc5344d4951b49f275c595  make-ca-1.16.1.tar.gz  https://github.com/lfs-book/make-ca/archive/v1.16.1/make-ca-1.16.1.tar.gz
c70ba58b36f944e8ba1d655ace552881  wget-1.25.0.tar.gz  https://ftpmirror.gnu.org/wget/wget-1.25.0.tar.gz
230131079987135cbe1eadb77a04af57  curl-8.21.0.tar.xz  https://curl.se/download/curl-8.21.0.tar.xz
a95119f402dfa0166c9dd1237239085c  openssh-10.5p1.tar.gz  https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-10.5p1.tar.gz
dcbf46f739ae06b076e1a11cbb271a10  sudo-1.9.17p2.tar.gz  https://www.sudo.ws/dist/sudo-1.9.17p2.tar.gz
5e36b19bcc9a817051a88c4167b51030  blfs-systemd-units-20251204.tar.xz  https://www.linuxfromscratch.org/blfs/downloads/13.1-systemd/blfs-systemd-units-20251204.tar.xz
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
done < md5sums.stage1
[ -z "$missing" ] || { echo "could not get:$missing"; exit 1; }
cut -d' ' -f1-3 md5sums.stage1 | md5sum -c
