# BLFS 13.1-systemd, Chapter 24. Graphical Environments: xcb-util-0.4.1 (page "xcb-util")
# main: https://xcb.freedesktop.org/dist/xcb-util-0.4.1.tar.xz  md5 34d749eab0fd0ffd519ac64798d79847
# Required: libxcb-1.17.0
# Optional: Doxygen-1.18.0 (for documentation)
# --- block 0 ---
./configure $XORG_CONFIG &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
