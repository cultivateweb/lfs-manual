# BLFS 13.1-systemd, Chapter 9. General Libraries: Wayland-Protocols-1.49 (page "wayland-protocols")
# main: https://gitlab.freedesktop.org/wayland/wayland-protocols/-/releases/1.49/downloads/wayland-protocols-1.49.tar.xz  md5 5685f769a227f2d4143d983ad07edaba
# Required: Wayland-1.26.0
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
