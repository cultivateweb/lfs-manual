# --- block 0 ---
./configure --prefix=/usr                   \
            --localstatedir=/var/lib/locate \
            --host=$LFS_TGT                 \
            --build=$(build-aux/config.guess)
# --- block 1 ---
make
# --- block 2 ---
make DESTDIR=$LFS install
