# BLFS sources of this stage go to /sources/blfs. The LFS system downloads them itself, with the
# wget it got in stage 1, and checks each file against the MD5 sum the book gives on its page.
# A file that does not come from the address on its page, or comes with another MD5 sum, is taken
# from the BLFS package server, as the book says (MIRROR in gen_blfs.py). A file already here is
# kept only if its MD5 sum is right.
mkdir -pv /sources/blfs
cd /sources/blfs
cat > md5sums.stage4 << "EOF"
230131079987135cbe1eadb77a04af57  curl-8.21.0.tar.xz  https://curl.se/download/curl-8.21.0.tar.xz
38857d10b5c5deb198d6989dacace2e6  libssh2-1.11.1.tar.gz  https://www.libssh2.org/download/libssh2-1.11.1.tar.gz
523ce01f0c109b5e7e1db49f9d0bde07  libssh2-1.11.1-security_fixes-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/libssh2-1.11.1-security_fixes-1.patch
c6fc3febcd3b1235cf4f00c3e05559b3  rustc-1.97.1-src.tar.xz  https://static.rust-lang.org/dist/rustc-1.97.1-src.tar.xz
758c02a1b621cc0868ee0a0d99573e6b  git-2.55.0.tar.xz  https://www.kernel.org/pub/software/scm/git/git-2.55.0.tar.xz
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
done < md5sums.stage4
[ -z "$missing" ] || { echo "could not get:$missing"; exit 1; }
cut -d' ' -f1-3 md5sums.stage4 | md5sum -c
