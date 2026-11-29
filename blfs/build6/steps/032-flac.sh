# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: FLAC-1.5.0 (page "flac")
# main: https://github.com/xiph/flac/releases/download/1.5.0/flac-1.5.0.tar.xz  md5 0bb45bcf74338b00efeec121fff27367
# Optional: libogg-1.3.6 , DocBook-utils-0.6.14 , Doxygen-1.18.0 , and Valgrind-3.27.1
# --- block 0 ---
./configure --prefix=/usr            \
            --disable-thorough-tests \
            --docdir=/usr/share/doc/flac-1.5.0 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
