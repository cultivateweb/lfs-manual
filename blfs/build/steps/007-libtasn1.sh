# BLFS 13.1-systemd, Chapter 9. General Libraries: libtasn1-4.21.0 (page "libtasn1")
# main: https://ftpmirror.gnu.org/libtasn1/libtasn1-4.21.0.tar.gz  md5 2ee1d9f3aa66f1e308c46a283aa9a8c2
# Optional: GTK-Doc-1.36.1 and Valgrind-3.27.1
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: API documentation, optional ---
