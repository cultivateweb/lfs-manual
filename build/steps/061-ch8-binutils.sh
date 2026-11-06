# --- block 0 ---
mkdir -v build
cd       build
# --- block 1 ---
../configure --prefix=/usr       \
             --sysconfdir=/etc   \
             --enable-ld=default \
             --enable-plugins    \
             --enable-shared     \
             --disable-werror    \
             --enable-64-bit-bfd \
             --enable-new-dtags  \
             --with-system-zlib  \
             --with-lib-path=/usr/lib \
             --enable-default-hash-style=gnu
# --- block 2 ---
make tooldir=/usr
# --- block 3: test, never stops the build ---
set +e
make -k check
echo "[test block 3 finished: exit $?]"
set -e
# --- block 4: test, never stops the build ---
set +e
grep '^FAIL:' $(find -name '*.log')
echo "[test block 4 finished: exit $?]"
set -e
# --- block 5 ---
make tooldir=/usr install
# --- block 6 ---
rm -rfv /usr/lib/lib{bfd,ctf,ctf-nobfd,gprofng,opcodes,sframe}.a \
        /usr/share/doc/gprofng/
