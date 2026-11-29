# BLFS 13.1-systemd, Chapter 24. Graphical Environments: util-macros-1.20.2 (page "util-macros")
# main: https://www.x.org/pub/individual/util/util-macros-1.20.2.tar.xz  md5 5f683a1966834b0a6ae07b3680bcb863
# Required: Xorg build environment (should be set for the following instructions to work)
# --- block 0 ---
./configure $XORG_CONFIG
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
