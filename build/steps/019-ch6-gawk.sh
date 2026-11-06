# --- block 0 ---
sed -i 's/extras//' Makefile.in
# --- block 1 ---
./configure --prefix=/usr   \
            --host=$LFS_TGT \
            --build=$(build-aux/config.guess)
# --- block 2 ---
make
# --- block 3 ---
make DESTDIR=$LFS install
