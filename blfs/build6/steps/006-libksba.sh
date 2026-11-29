# BLFS 13.1-systemd, Chapter 9. General Libraries: libksba-1.8.0 (page "libksba")
# main: https://www.gnupg.org/ftp/gcrypt/libksba/libksba-1.8.0.tar.bz2  md5 182951961170c12f6569454717a1383a
# Required: libgpg-error-1.61
# Optional: Valgrind-3.27.1
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
