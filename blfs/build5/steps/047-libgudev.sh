# BLFS 13.1-systemd, Chapter 9. General Libraries: libgudev-238 (page "libgudev")
# main: https://download.gnome.org/sources/libgudev/238/libgudev-238.tar.xz  md5 46da30a1c69101c3a13fa660d9ab7b73
# Required: GLib-2.88.3 (GObject Introspection required for GNOME)
# Optional: GTK-Doc-1.36.1 and umockdev-0.19.8 (for testing)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
