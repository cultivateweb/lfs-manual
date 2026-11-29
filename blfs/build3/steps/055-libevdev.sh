# BLFS 13.1-systemd, Chapter 24. Graphical Environments: libevdev 1.13.6 (page "libevdev")
# main: https://www.freedesktop.org/software/libevdev/libevdev-1.13.6.tar.xz  md5 4202ff132e3efe95fe9ca2c4f8f119f7
# libevdev Dependencies: Doxygen-1.18.0 , Valgrind-3.27.1 (optional for tests), and check (required for tests)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..                  \
      --prefix=$XORG_PREFIX     \
      --buildtype=release       \
      -D documentation=disabled \
      -D tests=disabled         &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
