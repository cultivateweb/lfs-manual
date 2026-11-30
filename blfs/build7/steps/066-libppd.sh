# BLFS 13.1-systemd, Chapter 46. Printing: libppd-2.1.1 (page "libppd")
# main: https://github.com/OpenPrinting/libppd/releases/download/2.1.1/libppd-2.1.1.tar.xz  md5 65accc86f9956a1160937b14e0f516a6
# Required: libcupsfilters-2.1.1
# --- block 0 ---
./configure --prefix=/usr                \
            --disable-static             \
            --with-cups-rundir=/run/cups \
            --enable-ppdc-utils          \
            --docdir=/usr/share/doc/libppd-2.1.1 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
