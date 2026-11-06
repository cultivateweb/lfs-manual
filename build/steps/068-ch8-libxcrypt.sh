# --- block 0 ---
sed -i '/strchr/s/const//' lib/crypt-{sm3,gost}-yescrypt.c
# --- block 1 ---
./configure --prefix=/usr                \
            --enable-hashes=strong,glibc \
            --enable-obsolete-api=no     \
            --disable-static             \
            --disable-failure-tokens
# --- block 2 ---
make
# --- block 3: test suite skipped ---
# --- block 4 ---
make install
# --- block 5 ---
make distclean
./configure --prefix=/usr                \
            --enable-hashes=strong,glibc \
            --enable-obsolete-api=glibc  \
            --disable-static             \
            --disable-failure-tokens
make
cp -av --remove-destination .libs/libcrypt.so.1* /usr/lib
