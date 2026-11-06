# --- block 0 ---
./configure --prefix=/usr        \
            --disable-static     \
            --enable-thread-safe \
            --docdir=/usr/share/doc/mpfr-4.2.2
# --- block 1 ---
make
make html
# --- block 2: test, never stops the build ---
set +e
make check
echo "[test block 2 finished: exit $?]"
set -e
# --- block 3 ---
make install
make install-html
