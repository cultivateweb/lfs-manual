# BLFS 13.1-systemd, Chapter 9. General Libraries: libwacom-2.19.1 (page "libwacom")
# main: https://github.com/linuxwacom/libwacom/releases/download/libwacom-2.19.1/libwacom-2.19.1.tar.xz  md5 83baa1eb388d506b670d13a8a18ff224
# Required: libevdev-1.13.6 and libgudev-238
# Recommended: libxml2-2.15.3
# Optional: Doxygen-1.18.0 , git-2.55.0 , librsvg-2.62.3 , Valgrind-3.27.1 (optional for some tests), and pytest-9.1.1 with python-libevdev and pyudev
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release \
      -D tests=disabled   &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: only "If upgrading from a previous version of libwacom"; it was not installed before ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
