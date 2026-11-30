# BLFS 13.1-systemd, Chapter 4. Security: gpgme-2.1.2 (page "gpgme")
# main: https://www.gnupg.org/ftp/gcrypt/gpgme/gpgme-2.1.2.tar.bz2  md5 58448073da13a22e878adfb22a988d4d
# Required: libassuan-3.0.2
# Recommended: GnuPG-2.5.21 (as per upstream recommendation)
# Optional: Doxygen-1.18.0
# --- block 0 ---
mkdir build &&
cd    build &&

../configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the test suite, which is not run ---
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
