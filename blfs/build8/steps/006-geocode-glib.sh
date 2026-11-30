# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: geocode-glib-3.26.4 (page "geocode-glib")
# main: https://download.gnome.org/sources/geocode-glib/3.26/geocode-glib-3.26.4.tar.xz  md5 4c0dcdb7ee1222435b20acd3d7b68cd1
# Required: json-glib-1.10.8 and libsoup-3.6.6
# Recommended: GLib-2.88.3 (with GObject Introspection)
# Optional: GTK-Doc-1.36.1
# --- block 0 ---
mkdir build                   &&
cd    build                   &&

meson setup --prefix=/usr           \
            --buildtype=release     \
            -D enable-gtk-doc=false \
            -D soup2=false          \
            ..                      &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
