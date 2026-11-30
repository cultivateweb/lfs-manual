# BLFS 13.1-systemd, Chapter 32. KDE Plasma: bolt-0.9.11 (page "bolt")
# main: https://gitlab.freedesktop.org/bolt/bolt/-/archive/0.9.11/bolt-0.9.11.tar.gz  md5 6fade22d3875b3ff480e26058571b534
# Required: GLib-2.88.3 and Polkit-127
# Optional: umockdev-0.19.8 (for testing), and asciidoc-10.2.1 (for documentation)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
