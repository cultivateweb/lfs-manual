# BLFS 13.1-systemd, Chapter 24. Graphical Environments: xcursor-themes-1.0.7 (page "xcursor-themes")
# main: https://www.x.org/pub/individual/data/xcursor-themes-1.0.7.tar.xz  md5 070993be1f010b09447ea24bab2c9846
# Required: Xorg Applications
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
