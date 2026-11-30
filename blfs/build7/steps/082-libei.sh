# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: libei-1.6.0 (page "libei")
# main: https://gitlab.freedesktop.org/libinput/libei/-/archive/1.6.0/libei-1.6.0.tar.bz2  md5 08186470213bdba5a4e58d322368f31d
# Optional: libevdev-1.13.6 , libxkbcommon-1.13.2 , libxml2-2.15.3 , munit , and structlog
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release -D tests=disabled &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the test suite, which is not run ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
