# BLFS 13.1-systemd, Chapter 9. General Libraries: libatasmart-0.19 (page "libatasmart")
# main: https://0pointer.de/public/libatasmart-0.19.tar.xz  md5 53afe2b155c36f658e121fe6def33e77
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make docdir=/usr/share/doc/libatasmart-0.19 install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
