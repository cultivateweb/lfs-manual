# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: Gjs-1.88.1 (page "gjs")
# main: https://download.gnome.org/sources/gjs/1.88/gjs-1.88.1.tar.xz  md5 851963b653cbcf8534dff8b9e719592e
# Required: Cairo-1.18.4 , dbus-1.16.2 , GLib-2.88.3 (with GObject Introspection), and SpiderMonkey from Firefox-140.14.0
# Optional (for tests): GTK-3.24.52 , GTK-4.22.4 , and Valgrind-3.27.1
# Optional: DTrace , LCOV , sysprof , and Systemtap
# --- block 0 ---
mkdir gjs-build &&
cd    gjs-build &&

meson setup --prefix=/usr          \
            --buildtype=release    \
            --wrap-mode=nofallback \
            ..                     &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
