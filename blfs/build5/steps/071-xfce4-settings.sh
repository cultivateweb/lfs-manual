# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: xfce4-settings-4.20.5 (page "xfce4-settings")
# main: https://archive.xfce.org/src/xfce/xfce4-settings/4.20/xfce4-settings-4.20.5.tar.bz2  md5 681c73af0e2db6f0e13ff61db265556c
# Required: Exo-4.20.0 and Garcon-4.20.0 | Required (Runtime): gnome-icon-theme-3.12.0 or lxde-icon-theme-0.5.1
# Recommended: libcanberra-0.30 , libnotify-0.8.8 and libxklavier-5.4
# Optional: colord-1.4.8 , libinput-1.31.3 , and UPower-1.91.3
# --- block 0 ---
./configure --prefix=/usr --sysconfdir=/etc &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
