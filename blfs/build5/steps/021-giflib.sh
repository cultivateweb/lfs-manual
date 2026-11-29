# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: giflib-6.1.3 (page "giflib")
# main: https://sourceforge.net/projects/giflib/files/giflib-6.1.3.tar.gz  md5 a70e90ff780e9ebee9cb84b82bbd46a7
# Optional: xmlto-0.0.29 (required if you run make after make clean ) [1]
# --- block 0 ---
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make PREFIX=/usr \
     DOCDIR=/usr/share/doc/giflib-6.1.3 install &&

rm -fv /usr/lib/libgif.a
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
