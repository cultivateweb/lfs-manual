# --- block 0 ---
sed '6031s/$add_dir//' -i ltmain.sh
# --- block 1 ---
mkdir -v build
cd       build
# --- block 2 ---
../configure                   \
    --prefix=/usr              \
    --build=$(../config.guess) \
    --host=$LFS_TGT            \
    --disable-nls              \
    --enable-shared            \
    --enable-gprofng=no        \
    --disable-werror           \
    --enable-64-bit-bfd        \
    --enable-new-dtags         \
    --enable-default-hash-style=gnu
# --- block 3 ---
make
# --- block 4 ---
make DESTDIR=$LFS install
# --- block 5 ---
rm -v $LFS/usr/lib/lib{bfd,ctf,ctf-nobfd,opcodes,sframe}.{a,la}
