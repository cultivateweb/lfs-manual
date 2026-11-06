# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/acl-2.4.0
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
