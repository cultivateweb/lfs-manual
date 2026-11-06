# --- block 0 ---
./configure --prefix=/usr       \
            --enable-shared     \
            --without-ensurepip \
            --without-static-libpython
# --- block 1 ---
make
# --- block 2 ---
make install
