# BLFS 13.1-systemd, Chapter 24. Graphical Environments: libxcvt-0.1.3 (page "libxcvt")
# main: https://www.x.org/pub/individual/lib/libxcvt-0.1.3.tar.xz  md5 7fb9c51d33a680f724f34da41768b1d0
# Required: Xorg build environment (should be set for the following instructions to work)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=$XORG_PREFIX --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
