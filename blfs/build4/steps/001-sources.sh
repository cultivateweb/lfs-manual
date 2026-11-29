# BLFS sources of this stage go to /sources/blfs. The LFS system downloads them itself, with the
# wget it got in stage 1, and checks each file against the MD5 sum the book gives on its page.
mkdir -pv /sources/blfs
cd /sources/blfs
cat > md5sums.stage4 << "EOF"
230131079987135cbe1eadb77a04af57  curl-8.21.0.tar.xz  https://curl.se/download/curl-8.21.0.tar.xz
38857d10b5c5deb198d6989dacace2e6  libssh2-1.11.1.tar.gz  https://www.libssh2.org/download/libssh2-1.11.1.tar.gz
523ce01f0c109b5e7e1db49f9d0bde07  libssh2-1.11.1-security_fixes-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/libssh2-1.11.1-security_fixes-1.patch
c6fc3febcd3b1235cf4f00c3e05559b3  rustc-1.97.1-src.tar.xz  https://static.rust-lang.org/dist/rustc-1.97.1-src.tar.xz
758c02a1b621cc0868ee0a0d99573e6b  git-2.55.0.tar.xz  https://www.kernel.org/pub/software/scm/git/git-2.55.0.tar.xz
EOF
while read -r md5 file url; do
  if [ ! -e "$file" ]; then
    wget -nv -O "$file.part" "$url"
    mv -v "$file.part" "$file"
  fi
done < md5sums.stage4
cut -d' ' -f1-3 md5sums.stage4 | md5sum -c
