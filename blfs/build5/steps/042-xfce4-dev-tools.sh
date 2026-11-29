# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: xfce4-dev-tools-4.20.0 (page "xfce4-dev-tools")
# main: http://archive.xfce.org/src/xfce/xfce4-dev-tools/4.20/xfce4-dev-tools-4.20.0.tar.bz2  md5 bea58046e67b4274c022fcff893fa350
# Required: GLib-2.88.3
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
