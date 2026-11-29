# BLFS 13.1-systemd, Chapter 24. Graphical Environments: xcb-proto-1.17.0 (page "xcb-proto")
# main: https://xorg.freedesktop.org/archive/individual/proto/xcb-proto-1.17.0.tar.xz  md5 c415553d2ee1a8cea43c3234a079b53f
# Recommended: Xorg build environment (needed for the instructions below)
# Optional: libxml2-2.15.3 (required to run the tests)
# --- block 0 ---
PYTHON=python3 ./configure $XORG_CONFIG
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: for an upgrade from version 1.15.1 or lower; it was not installed before ---
