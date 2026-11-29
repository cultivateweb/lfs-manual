# BLFS 13.1-systemd, Chapter 12. System Utilities: hwdata-0.410 (page "hwdata")
# main: https://github.com/vcrhonek/hwdata/archive/v0.410/hwdata-0.410.tar.gz  md5 07f1de937ff5b830280f6157221164eb
# --- block 0 ---
./configure --prefix=/usr --disable-blacklist
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
