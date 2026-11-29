# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: SBC-2.2 (page "sbc")
# main: https://www.kernel.org/pub/linux/bluetooth/sbc-2.2.tar.xz  md5 f3f1a4e69249241801bc8ddd6050de23
# Optional: libsndfile-1.2.2
# --- block 0 ---
./configure --prefix=/usr --disable-static --disable-tester &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
