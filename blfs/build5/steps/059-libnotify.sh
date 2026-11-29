# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: libnotify-0.8.8 (page "libnotify")
# main: https://download.gnome.org/sources/libnotify/0.8/libnotify-0.8.8.tar.xz  md5 35bef24dc1e9a336394556d09345e078
# Required: gdk-pixbuf-2.44.7 | Required (runtime): At least one of notification-daemon-3.20.0 , xfce4-notifyd-0.9.7 , or lxqt-notificationd-2.4.0
# Recommended: GTK-4.22.4 (required for tests)
# Optional (Required if building GNOME): GLib-2.88.3 (with GObject Introspection) | Optional: Gi-DocGen-2026.1 and xmlto-0.0.29 (for documentation), dbusmock-0.38.1 and xvfb-run (optional for the test suite)
# --- block 0 (changed: adds -D tests=false; the book: "Use this option if you have not installed the recommended dependency GTK-4.22.4") ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D gtk_doc=false    \
            -D man=false        \
            -D tests=false      \
            ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2 ---
ninja install &&
if [ -e /usr/share/doc/libnotify ]; then
  rm -rf /usr/share/doc/libnotify-0.8.8
  mv -v  /usr/share/doc/libnotify{,-0.8.8}
fi
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
