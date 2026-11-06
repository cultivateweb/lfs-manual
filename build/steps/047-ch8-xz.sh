# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/xz-5.8.3
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
