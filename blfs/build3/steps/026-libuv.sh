# BLFS 13.1-systemd, Chapter 9. General Libraries: libuv-1.52.1 (page "libuv")
# main: https://dist.libuv.org/dist/v1.52.1/libuv-v1.52.1.tar.gz  md5 db711bbe3822dd4fe51fad0cd78baa57
# Optional: sphinx-9.1.0
# --- block 0 ---
sh autogen.sh                              &&
./configure --prefix=/usr --disable-static &&
make 
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: man page, needs sphinx ---
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: man page, needs sphinx ---
