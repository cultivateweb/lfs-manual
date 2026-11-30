# BLFS 13.1-systemd, Chapter 9. General Libraries: inih-62 (page "inih")
# main: https://github.com/benhoyt/inih/archive/r62/inih-r62.tar.gz  md5 c0c6982525958a0376a3cb5bfbee14a0
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
