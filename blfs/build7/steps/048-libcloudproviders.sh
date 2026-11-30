# BLFS 13.1-systemd, Chapter 9. General Libraries: libcloudproviders-0.3.6 (page "libcloudproviders")
# main: https://download.gnome.org/sources/libcloudproviders/0.3/libcloudproviders-0.3.6.tar.xz  md5 f0f994bdc36fdfe9b31e3655b8071599
# Required: GLib-2.88.3 (with GObject Introspection) and Vala-0.56.19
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
