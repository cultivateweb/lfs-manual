# BLFS 13.1-systemd, Chapter 9. General Libraries: GLib-2.88.3 (page "glib2")
# main: https://download.gnome.org/sources/glib/2.88/glib-2.88.3.tar.xz  md5 b61c04cfbf55b0d24fbe64e4ac9e9d56
# extra: https://download.gnome.org/sources/gobject-introspection/1.86/gobject-introspection-1.86.0.tar.xz  md5 fa0f2ae76868bf35ff725f940d75ec16
# optional patch: https://www.linuxfromscratch.org/patches/blfs/13.1/glib-skip_warnings-1.patch
# Recommended: docutils-0.23 , and libxslt-1.1.45 | Additional Runtime Dependencies: Quoted directly from the INSTALL file: “ Some of the mimetype-related functionality in GIO requires the update-mime-database and update-desktop-database utilities, ” which are part of shared-mime-info-2.5.1 and deskto
# Optional: Cairo-1.18.4 (for some GObject Introspection tests), dbus-1.16.2 (for some tests), Fuse-3.18.2 and bindfs (both needed for one test), GDB-17.2 (for bindings), Gjs-1.88.1 (for some GObject Introspection tests), GTK-Doc-1.36.1 (for GObject Introspection documentation), docbook-xml-4.5 , docb
# --- block 0: skipped: optional patch: choosing which log messages are shown ---
# --- block 1: skipped: for a previous version of GLib; it was not installed before ---
# --- block 2 ---
mkdir build &&
cd    build &&

meson setup ..                  \
      --prefix=/usr             \
      --buildtype=release       \
      -D introspection=disabled \
      -D glib_debug=disabled    \
      -D man-pages=enabled      \
      -D sysprof=disabled       &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
tar xf ../../gobject-introspection-1.86.0.tar.xz &&

meson setup gobject-introspection-1.86.0 gi-build \
            --prefix=/usr --buildtype=release     &&
ninja -C gi-build
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5 ---
ninja -C gi-build install
rc=$?; [ $rc -eq 0 ] || { echo "block 5 failed: exit $rc"; exit $rc; }
# --- block 6 ---
meson configure -D introspection=enabled &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 6 failed: exit $rc"; exit $rc; }
# --- block 7: skipped: API documentation, needs Gi-DocGen ---
# --- block 8 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 8 failed: exit $rc"; exit $rc; }
