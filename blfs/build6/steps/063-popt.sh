# BLFS 13.1-systemd, Chapter 9. General Libraries: Popt-1.19 (page "popt")
# main: https://ftp.osuosl.org/pub/rpm/popt/releases/popt-1.x/popt-1.19.tar.gz  md5 eaa2135fddb6eb03f2c87ee1823e5a78
# Optional: Doxygen-1.18.0 (for generating documentation)
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Doxygen ---
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: installs the API documentation of block 1, which is not made ---
