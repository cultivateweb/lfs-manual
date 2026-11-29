# BLFS 13.1-systemd, Chapter 24. Graphical Environments: XKeyboardConfig-2.48 (page "xkeyboard-config")
# main: https://www.x.org/pub/individual/data/xkeyboard-config/xkeyboard-config-2.48.tar.xz  md5 575106aff79b589abe4aff6c4bff4782
# Required: Xorg Libraries
# Optional (required for tests): libxkbcommon-1.13.2 , pytest-9.1.1 with optionally xdist (speeds up the tests), and Xorg Applications
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=$XORG_PREFIX --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: for an upgrade from version 2.44 or earlier; it was not installed before ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
