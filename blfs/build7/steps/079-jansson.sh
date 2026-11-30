# BLFS 13.1-systemd, Chapter 9. General Libraries: Jansson-2.15.1 (page "jansson")
# main: https://github.com/akheron/jansson/releases/download/v2.15.1/jansson-2.15.1.tar.bz2  md5 d78dc70210ed2052fe1f97cf3fd3ed72
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
