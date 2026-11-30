# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: libexif-0.6.26 (page "libexif")
# main: https://github.com/libexif/libexif/releases/download/v0.6.26/libexif-0.6.26.tar.bz2  md5 d659a750d1be6330105de54eb3bf627a
# Optional (to Build Documentation): Doxygen-1.18.0 and Graphviz-15.1.1
# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --with-doc-dir=/usr/share/doc/libexif-0.6.26 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
