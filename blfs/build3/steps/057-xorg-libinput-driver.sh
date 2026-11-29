# BLFS 13.1-systemd, Chapter 24. Graphical Environments: Xorg Libinput Driver-1.5.0 (page "xorg-libinput-driver")
# main: https://www.x.org/pub/individual/driver/xf86-input-libinput-1.5.0.tar.xz  md5 f8d0fb6987d843e688d597c2b66ec824
# Xorg Libinput Driver Dependencies: libinput-1.31.3 and Xorg-Server-21.1.24
# --- block 0 ---
./configure $XORG_CONFIG &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
