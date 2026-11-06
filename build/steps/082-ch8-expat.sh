# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/expat-2.8.3
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
# --- block 4 ---
install -v -m644 doc/*.{html,css} /usr/share/doc/expat-2.8.3
