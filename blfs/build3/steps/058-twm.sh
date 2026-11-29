# BLFS 13.1-systemd, Chapter 24. Graphical Environments: twm-1.0.13.1 (page "twm")
# main: https://www.x.org/pub/individual/app/twm-1.0.13.1.tar.xz  md5 2a337b776c904eab5b874eddc0124d4f
# Required: Xorg-Server-21.1.24
# --- block 0 ---
sed -i -e '/^rcdir =/s,^\(rcdir = \).*,\1/etc/X11/app-defaults,' src/Makefile.in &&
./configure $XORG_CONFIG &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
