# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: librest-0.10.2 (page "librest")
# main: https://download.gnome.org/sources/librest/0.10/librest-0.10.2.tar.xz  md5 32b0ecf86932cd45b4e7078690c8306f
# Required: json-glib-1.10.8 , libsoup-3.6.6 , and make-ca-1.16.1
# Recommended: GLib-2.88.3 (with GObject Introspection)
# Optional: Gi-DocGen-2026.1 , libadwaita-1.9.3 and gtksourceview5-5.20.0 (to build the demo), and Vala-0.56.19
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D examples=false   \
            -D gtk_doc=false    \
            ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
