# --- block 0 ---
mkdir -v build
cd       build
# --- block 1 ---
../configure --prefix=$LFS/tools \
             --with-sysroot=$LFS \
             --target=$LFS_TGT   \
             --disable-nls       \
             --enable-gprofng=no \
             --disable-werror    \
             --enable-new-dtags  \
             --enable-default-hash-style=gnu
# --- block 2 ---
make
# --- block 3 ---
make install
