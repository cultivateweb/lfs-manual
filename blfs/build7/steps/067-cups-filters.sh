# BLFS 13.1-systemd, Chapter 46. Printing: cups-filters-2.0.1 (page "cups-filters")
# main: https://github.com/OpenPrinting/cups-filters/releases/download/2.0.1/cups-filters-2.0.1.tar.xz  md5 b40d0f135af414666e1c3917983a1bb3
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/cups-filters-2.0.1-security_fix-1.patch
# Required: libcupsfilters-2.1.1 and libppd-2.1.1
# Optional (runtime): cups-browsed-2.1.1 (if you need Network Discovery capabilities)
# --- block 0 ---
sed -i '/proc_func)()/s/()/(FILE*, FILE*, void*)/' filter/foomatic-rip/process.h
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
patch -Np1 -i ../cups-filters-2.0.1-security_fix-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/cups-filters-2.0.1 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
