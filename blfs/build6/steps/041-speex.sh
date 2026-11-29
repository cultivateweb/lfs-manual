# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: Speex-1.2.1 (page "speex")
# main: https://downloads.xiph.org/releases/speex/speex-1.2.1.tar.gz  md5 fe7bf610883ff202092b92c72fe0fe3e
# extra: https://downloads.xiph.org/releases/speex/speexdsp-1.2.1.tar.gz  md5 e6eb5ddef743a362c8018f260b91dca5
# Required: libogg-1.3.6
# Optional: Valgrind-3.27.1
# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/speex-1.2.1 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
cd ..                          &&
tar -xf speexdsp-1.2.1.tar.gz &&
cd speexdsp-1.2.1             &&

./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/speexdsp-1.2.1 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
