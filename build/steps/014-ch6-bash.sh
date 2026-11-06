# --- block 0 ---
./configure --prefix=/usr                      \
            --build=$(sh support/config.guess) \
            --host=$LFS_TGT                    \
            --without-bash-malloc              \
            --docdir=/usr/share/doc/bash-5.3
# --- block 1 ---
make
# --- block 2 ---
make DESTDIR=$LFS install
# --- block 3 ---
ln -sv bash $LFS/bin/sh
