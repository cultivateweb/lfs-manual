# BLFS 13.1-systemd, Chapter 43. Audio Utilities: LAME-3.100 (page "lame")
# main: https://downloads.sourceforge.net/lame/lame-3.100.tar.gz  md5 83e260acbe4389b54fe08e0bdbf7cddb
# Optional: Dmalloc , Electric Fence , libsndfile-1.2.2 and NASM-3.02
# --- block 0 ---
sed -i -e 's/^\(\s*hardcode_libdir_flag_spec\s*=\).*/\1/' configure
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
./configure --prefix=/usr --enable-mp3rtp --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make pkghtmldir=/usr/share/doc/lame-3.100 install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
