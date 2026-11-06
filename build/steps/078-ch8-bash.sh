# --- block 0 ---
./configure --prefix=/usr             \
            --without-bash-malloc     \
            --with-installed-readline \
            --docdir=/usr/share/doc/bash-5.3
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3: test suite skipped ---
# --- block 4 ---
make install
# --- block 5: skipped, optional or not for this setup ---
