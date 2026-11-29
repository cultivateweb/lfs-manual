# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: Pixman-0.46.4 (page "pixman")
# main: https://www.cairographics.org/releases/pixman-0.46.4.tar.gz  md5 c08173c8e1d2cc79428d931c13ffda59
# Optional: libpng-1.6.58 and GTK-3.24.52 (for tests and demos)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
