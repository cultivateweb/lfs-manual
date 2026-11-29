# BLFS 13.1-systemd, Chapter 24. Graphical Environments: libXau-1.0.12 (page "libXau")
# main: https://www.x.org/pub/individual/lib/libXau-1.0.12.tar.xz  md5 4c9f81acf00b62e5de56a912691bd737
# Required: xorgproto-2025.1
# --- block 0 ---
./configure $XORG_CONFIG &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
