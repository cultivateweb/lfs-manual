# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: libshumate-1.6.3 (page "libshumate")
# main: https://download.gnome.org/sources/libshumate/1.6/libshumate-1.6.3.tar.xz  md5 42afb4ec07d34e5158febb260b65ab76
# Required: GTK-4.22.4 , libsoup-3.6.6 , and Protobuf-c-1.5.2
# Recommended: GLib-2.88.3 (with GObject Introspection) (required for gnome-maps)
# Optional: Gi-DocGen-2026.1 , Valgrind-3.27.1 , and sysprof
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr          \
            --buildtype=release    \
            --wrap-mode=nodownload \
            -D gtk_doc=false       \
            ..                     &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
