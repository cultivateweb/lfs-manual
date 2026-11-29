# BLFS 13.1-systemd, Chapter 9. General Libraries: Wayland-1.26.0 (page "wayland")
# main: https://gitlab.freedesktop.org/wayland/wayland/-/releases/1.26.0/downloads/wayland-1.26.0.tar.xz  md5 64c593ccf6820635765a952ec5f34fbb
# Required: libxml2-2.15.3
# Optional: Doxygen-1.18.0 , Graphviz-15.1.1 and xmlto-0.0.29 (to build the API documentation) and mdBook (to build the manual pages)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release \
      -D documentation=false &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
