# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: Garcon-4.20.0 (page "garcon")
# main: https://archive.xfce.org/src/xfce/garcon/4.20/garcon-4.20.0.tar.bz2  md5 fe17e9cb15a62013e0086183a446e89e
# Required: libxfce4ui-4.20.2 and GTK-3.24.52
# Optional: GTK-Doc-1.36.1
# --- block 0 ---
./configure --prefix=/usr --sysconfdir=/etc &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
