# BLFS 13.1-systemd, Chapter 17. Networking Libraries: glib-networking-2.80.1 (page "glib-networking")
# main: https://download.gnome.org/sources/glib-networking/2.80/glib-networking-2.80.1.tar.xz  md5 405e6c058723217a1307ba8415615f9d
# Required: GLib-2.88.3 and GnuTLS-3.8.13
# Recommended: gsettings-desktop-schemas-50.1 (for the applications using this package to use proxy server settings in GNOME) and make-ca-1.16.1
# Optional: libproxy-0.5.12
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup             \
   --prefix=/usr        \
   --buildtype=release  \
   -D libproxy=disabled \
   .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
