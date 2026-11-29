# BLFS 13.1-systemd, Chapter 24. Graphical Environments: xinit-1.4.4 (page "xinit")
# main: https://www.x.org/pub/individual/app/xinit-1.4.4.tar.xz  md5 e7430a710261c9129b1280f26cb159a5
# Required: Xorg Libraries
# Recommended (runtime only): twm-1.0.13.1 , xclock-1.2.1 , and xterm-411 (used in the default xinitrc file)
# --- block 0 ---
./configure $XORG_CONFIG --with-xinitdir=/etc/X11/app-defaults &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&
ldconfig
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
