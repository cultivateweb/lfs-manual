# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: libpeas-1.38.1 (page "libpeas")
# main: https://download.gnome.org/sources/libpeas/1.38/libpeas-1.38.1.tar.xz  md5 5e2388cd39322cd121be67ef398297d6
# Required: GLib-2.88.3 (with GObject Introspection) and GTK-3.24.52
# Recommended: libxml2-2.15.3
# Optional: Gi-DocGen-2026.1 , Glade , embed , LGI (for LUA bindings, built with LUA-5.1), with either luajit-20260213 or LUA-5.1
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr          \
            --buildtype=release    \
            --wrap-mode=nofallback \
            -D python3=false       \
            ..                     &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
