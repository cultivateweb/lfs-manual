# BLFS 13.1-systemd, Chapter 9. General Libraries: libaio-0.3.113 (page "libaio")
# main: https://releases.pagure.org/libaio/libaio-0.3.113.tar.gz  md5 7d5be185f20eeaae15e267419950aaf7
# --- block 0 ---
sed -i '/install.*libaio.a/s/^/#/' src/Makefile
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: fixes the test suite, which is not run (and only on i686) ---
# --- block 2 ---
make
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
