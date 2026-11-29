# BLFS 13.1-systemd, Chapter 9. General Libraries: npth-1.8 (page "npth")
# main: https://www.gnupg.org/ftp/gcrypt/npth/npth-1.8.tar.bz2  md5 cb4fc0402be5ba67544e499cb2c1a74d
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
