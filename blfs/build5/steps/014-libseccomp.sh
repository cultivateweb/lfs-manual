# BLFS 13.1-systemd, Chapter 9. General Libraries: libseccomp-2.6.1 (page "libseccomp")
# main: https://github.com/seccomp/libseccomp/releases/download/v2.6.1/libseccomp-2.6.1.tar.gz  md5 33a3a5d4c526a739515ff4dc53cdc192
# Optional: Which-2.25 (needed for tests), Valgrind-3.27.1 , cython-3.2.9 (for python bindings), and LCOV
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
