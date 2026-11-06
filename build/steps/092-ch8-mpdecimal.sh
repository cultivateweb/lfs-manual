# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/mpdecimal-4.0.1
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
