# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: FriBidi-1.0.16 (page "fribidi")
# main: https://github.com/fribidi/fribidi/releases/download/v1.0.16/fribidi-1.0.16.tar.xz  md5 333ad150991097a627755b752b87f9ff
# Optional: c2man (to build man pages)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
