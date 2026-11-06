# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/gettext-1.0
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
chmod -v 0755 /usr/lib/preloadable_libintl.so
