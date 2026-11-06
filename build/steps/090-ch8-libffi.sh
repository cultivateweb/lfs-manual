# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --with-gcc-arch=native
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
