# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: xfce4-power-manager-4.20.1 (page "xfce4-power-manager")
# main: https://archive.xfce.org/src/xfce/xfce4-power-manager/4.20/xfce4-power-manager-4.20.1.tar.bz2  md5 021ff5a9f6111e3bedfad87dddf91420
# Required: libnotify-0.8.8 , UPower-1.91.3 , and xfce4-panel-4.20.8
# Recommended: Polkit-127 (required for laptop backlight control)
# Optional: NetworkManager-1.58.1
# --- block 0 ---
./configure --prefix=/usr --sysconfdir=/etc &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
