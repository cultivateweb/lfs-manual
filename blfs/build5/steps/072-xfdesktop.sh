# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: Xfdesktop-4.20.2 (page "xfdesktop")
# main: https://archive.xfce.org/src/xfce/xfdesktop/4.20/xfdesktop-4.20.2.tar.bz2  md5 8789870145b82f5ba4f35c8a6522db2e
# Required: Exo-4.20.0 , libxfce4windowing-4.20.7 , and libwnck-43.3
# Recommended: libnotify-0.8.8 , startup-notification-0.12 and thunar-4.20.9
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
