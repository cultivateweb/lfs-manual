# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/mpc-1.4.1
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
