# BLFS 13.1-systemd, Chapter 9. General Libraries: mtdev-1.1.7 (page "mtdev")
# main: https://bitmath.org/code/mtdev/mtdev-1.1.7.tar.bz2  md5 483ed7fdf7c1e7b7375c05a62848cce7
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
