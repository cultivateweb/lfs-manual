# BLFS 13.1-systemd, Chapter 24. Graphical Environments: xclock-1.2.1 (page "xclock")
# main: https://www.x.org/pub/individual/app/xclock-1.2.1.tar.xz  md5 73ae5b4b4b839e13891f9c7d6970b150
# Required: Xorg Libraries
# --- block 0 ---
./configure $XORG_CONFIG &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
