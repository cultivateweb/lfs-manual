# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: libxfce4ui-4.20.2 (page "libxfce4ui")
# main: https://archive.xfce.org/src/xfce/libxfce4ui/4.20/libxfce4ui-4.20.2.tar.bz2  md5 ce54074a9ed7964b4a3274e8ac74d949
# Required: GTK-3.24.52 and Xfconf-4.20.0
# Recommended: startup-notification-0.12
# Optional: GTK-Doc-1.36.1 , libgtop-2.41.3 , libgudev-238 , and Glade
# --- block 0 ---
./configure --prefix=/usr --sysconfdir=/etc &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
