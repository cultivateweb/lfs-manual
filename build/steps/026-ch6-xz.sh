# --- block 0 ---
./configure --prefix=/usr                     \
            --host=$LFS_TGT                   \
            --build=$(build-aux/config.guess) \
            --disable-static                  \
            --docdir=/usr/share/doc/xz-5.8.3
# --- block 1 ---
make
# --- block 2 ---
make DESTDIR=$LFS install
# --- block 3 ---
rm -v $LFS/usr/lib/liblzma.la
