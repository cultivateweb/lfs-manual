# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: libgweather-4.6.0 (page "libgweather")
# main: https://download.gnome.org/sources/libgweather/4.6/libgweather-4.6.0.tar.xz  md5 c52f40f2e6d6708763f15eb17ce45b97
# Required: geocode-glib-3.26.4 , gweather-locations-2026.2 , libsoup-3.6.6 , and PyGObject-3.56.3
# Recommended: GLib-2.88.3 (with GObject Introspection), libxml2-2.15.3 , and Vala-0.56.19
# Optional: Gi-DocGen-2026.1 (gi-docgen is also provided as a meson subproject, which will be used if -D gtk_doc=false is not passed to meson ), LLVM-22.1.8 (for clang-format), and pylint
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D gtk_doc=false    \
            ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
