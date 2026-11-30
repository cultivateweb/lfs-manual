# BLFS 13.1-systemd, Chapter 11. General Utilities: xdg-dbus-proxy-0.1.8 (page "xdg-dbus-proxy")
# main: https://github.com/flatpak/xdg-dbus-proxy/releases/download/0.1.8/xdg-dbus-proxy-0.1.8.tar.xz  md5 1a7b7a5f82653163495e82f7c9da7a36
# Required: GLib-2.88.3
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
