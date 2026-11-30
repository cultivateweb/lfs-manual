# BLFS 13.1-systemd, Chapter 17. Networking Libraries: rpcsvc-proto-1.4.4 (page "rpcsvc-proto")
# main: https://github.com/thkukuk/rpcsvc-proto/releases/download/v1.4.4/rpcsvc-proto-1.4.4.tar.xz  md5 bf908de360308d909e9cc469402ff2ef
# --- block 0 ---
./configure --sysconfdir=/etc &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
