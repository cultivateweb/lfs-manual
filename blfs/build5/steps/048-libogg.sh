# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libogg-1.3.6 (page "libogg")
# main: https://downloads.xiph.org/releases/ogg/libogg-1.3.6.tar.xz  md5 529275432dff072f63d4ed0f1f961384
# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/libogg-1.3.6 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
