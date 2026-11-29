# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: xfce4-panel-4.20.8 (page "xfce4-panel")
# main: https://archive.xfce.org/src/xfce/xfce4-panel/4.20/xfce4-panel-4.20.8.tar.bz2  md5 c4c7919a07c2c48cffea7a608ea86803
# Required: Cairo-1.18.4 , Exo-4.20.0 , Garcon-4.20.0 , libwnck-43.3 , and libxfce4windowing-4.20.7
# Optional: GTK-Doc-1.36.1 and libdbusmenu
# --- block 0 ---
./configure --prefix=/usr --sysconfdir=/etc &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
