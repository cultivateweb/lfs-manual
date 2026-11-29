# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: Xfwm4-4.20.0 (page "xfwm4")
# main: https://archive.xfce.org/src/xfce/xfwm4/4.20/xfwm4-4.20.0.tar.bz2  md5 e74cfb30b6e9ebf9cbaac0827dd534e3
# Required: libwnck-43.3 and libxfce4ui-4.20.2
# Recommended: startup-notification-0.12
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
