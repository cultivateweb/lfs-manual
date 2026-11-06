# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --enable-libgdbm-compat
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
