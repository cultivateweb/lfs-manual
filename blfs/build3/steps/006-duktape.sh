# BLFS 13.1-systemd, Chapter 9. General Libraries: duktape-2.7.0 (page "duktape")
# main: https://duktape.org/duktape-2.7.0.tar.xz  md5 b3200b02ab80125b694bae887d7c1ca6
# --- block 0 ---
sed -i 's/-Os/-O2/' Makefile.sharedlibrary
make -f Makefile.sharedlibrary INSTALL_PREFIX=/usr
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make -f Makefile.sharedlibrary INSTALL_PREFIX=/usr install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
