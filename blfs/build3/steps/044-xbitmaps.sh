# BLFS 13.1-systemd, Chapter 24. Graphical Environments: xbitmaps-1.1.4 (page "xbitmaps")
# main: https://www.x.org/pub/individual/data/xbitmaps-1.1.4.tar.xz  md5 793992635c45250028eaec226af416fc
# Required: util-macros-1.20.2
# --- block 0 ---
./configure $XORG_CONFIG
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
