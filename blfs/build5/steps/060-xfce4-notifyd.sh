# BLFS 13.1-systemd, Chapter 36. Xfce Applications: xfce4-notifyd-0.9.7 (page "xfce4-notifyd")
# main: https://archive.xfce.org/src/apps/xfce4-notifyd/0.9/xfce4-notifyd-0.9.7.tar.bz2  md5 d5bfe1fd8e8da9d64367a1f520d88633
# Required: libnotify-0.8.8 , libxfce4ui-4.20.2 , libcanberra-0.30 , xfce4-dev-tools-4.20.0 , and xfce4-panel-4.20.8
# --- block 0 ---
./configure --prefix=/usr --sysconfdir=/etc &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: a test in a running desktop; the test of Xfce does it (scripts/lfs-boot-test.py --xfce) ---
