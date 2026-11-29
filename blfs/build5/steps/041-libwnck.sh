# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: libwnck-43.3 (page "libwnck")
# main: https://download.gnome.org/sources/libwnck/43/libwnck-43.3.tar.xz  md5 61938ba1c41f38c9c12033aca5706598
# Required: GTK-3.24.52
# Recommended: GLib-2.88.3 (with GObject Introspection) and startup-notification-0.12
# Optional: GTK-Doc-1.36.1
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
