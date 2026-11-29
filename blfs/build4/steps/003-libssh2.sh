# BLFS 13.1-systemd, Chapter 9. General Libraries: libssh2-1.11.1 (page "libssh2")
# main: https://www.libssh2.org/download/libssh2-1.11.1.tar.gz  md5 38857d10b5c5deb198d6989dacace2e6
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/libssh2-1.11.1-security_fixes-1.patch
# Optional: CMake-4.4.2 (can be used instead of the configure script), libgcrypt-1.12.2 (can be used instead of OpenSSL), OpenSSH-10.5p1 (for some tests), and Docker (for some tests)
# --- block 0 ---
patch -Np1 -i ../libssh2-1.11.1-security_fixes-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
./configure --prefix=/usr          \
            --disable-docker-tests \
            --disable-static       &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
