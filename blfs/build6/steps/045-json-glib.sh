# BLFS 13.1-systemd, Chapter 9. General Libraries: json-glib-1.10.8 (page "json-glib")
# main: https://download.gnome.org/sources/json-glib/1.10/json-glib-1.10.8.tar.xz  md5 95c3d5dd56d4ada808480739889b75bc
# Required: GLib-2.88.3 (GObject Introspection required if building GNOME)
# Optional: docutils-0.23 and Gi-DocGen-2026.1
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
meson configure -D man=true &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: API documentation, needs Gi-DocGen ---
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
