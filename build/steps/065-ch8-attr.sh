# --- block 0 ---
./configure --prefix=/usr     \
            --disable-static  \
            --sysconfdir=/etc \
            --docdir=/usr/share/doc/attr-2.6.0
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
