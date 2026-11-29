# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libsndfile-1.2.2 (page "libsndfile")
# main: https://github.com/libsndfile/libsndfile/releases/download/1.2.2/libsndfile-1.2.2.tar.xz  md5 04e2e6f726da7c5dc87f8cf72f250d04
# Recommended: FLAC-1.5.0 , Opus-1.6.1 , and libvorbis-1.3.7
# Optional: alsa-lib-1.2.16.1 , LAME-3.100 , mpg123-1.33.7 , and Speex-1.2.1
# --- block 0 ---
sed -i '/typedef enum/,/bool ;/d' src/ALAC/alac_{en,de}coder.c
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
./configure --prefix=/usr    \
            --docdir=/usr/share/doc/libsndfile-1.2.2 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: only when running the test suite, which is not run ---
# --- block 3 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
