# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libvpx-1.16.0 (page "libvpx")
# main: https://github.com/webmproject/libvpx/archive/v1.16.0/libvpx-1.16.0.tar.gz  md5 fb51551487ecfdec93f3d243b7fb1a67
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/libvpx-1.16.0-security_fix-1.patch
# Recommended: yasm-1.3.0 or NASM-3.02 , and Which-2.25 (so configure can find yasm)
# Optional: cURL-8.21.0 (to download test files) and Doxygen-1.18.0 (to build documentation)
# --- block 0: skipped: only when upgrading from a previous version; libvpx was not installed before ---
# --- block 1 ---
patch -Np1 -i ../libvpx-1.16.0-security_fix-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
sed -i 's/cp -p/cp/' build/make/Makefile &&

mkdir libvpx-build            &&
cd    libvpx-build            &&

../configure --prefix=/usr    \
             --enable-shared  \
             --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
