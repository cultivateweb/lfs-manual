# --- block 0 ---
patch -Np1 -i ../bzip2-1.0.8-install_docs-1.patch
# --- block 1 ---
sed -i 's@\(ln -s -f \)$(PREFIX)/bin/@\1@' Makefile
# --- block 2 ---
sed -i "s@(PREFIX)/man@(PREFIX)/share/man@g" Makefile
# --- block 3 ---
make -f Makefile-libbz2_so
make clean
# --- block 4 ---
make
# --- block 5 ---
make PREFIX=/usr install
# --- block 6 ---
cp -av libbz2.so.* /usr/lib
ln -sfv libbz2.so.1.0.8 /usr/lib/libbz2.so
# --- block 7 ---
ln -sfv libbz2.so.1.0.8 /usr/lib/libbz2.so.1
# --- block 8 ---
cp -v bzip2-shared /usr/bin/bzip2
for i in /usr/bin/{bzcat,bunzip2}; do
  ln -sfv bzip2 $i
done
# --- block 9 ---
rm -fv /usr/lib/libbz2.a
