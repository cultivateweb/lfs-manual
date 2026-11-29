# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: libpng-1.6.58 (page "libpng")
# main: https://downloads.sourceforge.net/libpng/libpng-1.6.58.tar.xz  md5 c6c372a9d7754c66e0b77a8d34987a3b
# recommended patch: https://downloads.sourceforge.net/sourceforge/libpng-apng/libpng-1.6.58-apng.patch.gz  md5 1eef1ddd6def88814d1a65ce1f4dceb9
# --- block 0 ---
zcat ../libpng-1.6.58-apng.patch.gz | patch -p1
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install &&
install -vDm644 README libpng-manual.txt -t /usr/share/doc/libpng-1.6.58
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
