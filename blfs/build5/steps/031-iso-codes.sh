# BLFS 13.1-systemd, Chapter 11. General Utilities: ISO Codes-4.20.1 (page "iso-codes")
# main: https://salsa.debian.org/iso-codes-team/iso-codes/-/archive/v4.20.1/iso-codes-v4.20.1.tar.gz  md5 a8f16a62662ec13e55ca255a7c036ee3
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
