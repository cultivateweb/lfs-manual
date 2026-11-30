# BLFS 13.1-systemd, Chapter 9. General Libraries: Exempi-2.6.6 (page "exempi")
# main: https://libopenraw.freedesktop.org/download/exempi-2.6.6.tar.xz  md5 f955e63dbd7b91c016f802c678e0e773
# Required: Boost-1.92.0
# Optional: Valgrind-3.27.1
# --- block 0: skipped: only "If you intend to run the regression tests"; they are not run ---
# --- block 1 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
