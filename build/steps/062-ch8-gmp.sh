# --- block 0: skipped, optional or not for this setup ---
# --- block 1 ---
sed -i '/long long t1;/,+1s/()/(...)/' configure
# --- block 2 ---
./configure --prefix=/usr    \
            --enable-cxx     \
            --disable-static \
            --docdir=/usr/share/doc/gmp-6.3.0
# --- block 3 ---
make
make html
# --- block 4: test, never stops the build ---
set +e
make check
echo "[test block 4 finished: exit $?]"
set -e
# --- block 5: test, never stops the build ---
set +e
cat $(find -name '*.log') | grep -c ^PASS
echo "[test block 5 finished: exit $?]"
set -e
# --- block 6 ---
make install
make install-html
