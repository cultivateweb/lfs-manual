# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/flex-2.6.4
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
# --- block 4 ---
ln -sv flex   /usr/bin/lex
ln -sv flex.1 /usr/share/man/man1/lex.1
