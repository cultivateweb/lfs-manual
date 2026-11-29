# BLFS 13.1-systemd, Chapter 9. General Libraries: libarchive-3.8.9 (page "libarchive")
# main: https://github.com/libarchive/libarchive/releases/download/v3.8.9/libarchive-3.8.9.tar.xz  md5 535e3afec5f61d493f0b1b9e8bcf7539
# Optional: libxml2-2.15.3 , LZO-2.10 , and Nettle-4.0
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ln -sfv bsdunzip /usr/bin/unzip
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
