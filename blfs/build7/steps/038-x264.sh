# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: x264-20250815 (page "x264")
# main: https://anduin.linuxfromscratch.org/BLFS/x264/x264-20250815.tar.xz  md5 a4adb6f7d2644043765885e54abc3955
# Recommended: NASM-3.02
# Optional: ffms2 , gpac or liblsmash
# --- block 0 ---
./configure --prefix=/usr   \
            --enable-shared \
            --disable-cli   &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
