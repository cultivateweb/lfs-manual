# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: libxfce4windowing-4.20.7 (page "libxfce4windowing")
# main: https://archive.xfce.org/src/xfce/libxfce4windowing/4.20/libxfce4windowing-4.20.7.tar.bz2  md5 7f409dec4961e9340a29b273029453d2
# Required: GTK-3.24.52 , libdisplay-info-0.4.0 , libwnck-43.3 and xfce4-dev-tools-4.20.0
# Optional: GTK-Doc-1.36.1
# --- block 0 ---
./configure --prefix=/usr     \
            --sysconfdir=/etc \
            --enable-x11      \
            --disable-debug   &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
