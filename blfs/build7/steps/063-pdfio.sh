# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: pdfio-1.6.4 (page "pdfio")
# main: https://github.com/michaelrsweet/pdfio/releases/download/v1.6.4/pdfio-1.6.4.tar.gz  md5 21d128da7e16b8035e5eab0676c7496d
# Recommended: libpng-1.6.58
# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --enable-shared  &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&
mv -v /usr/share/doc/pdfio{,-1.6.4}
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
