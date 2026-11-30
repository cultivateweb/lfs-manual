# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: GSound-1.0.3 (page "gsound")
# main: https://download.gnome.org/sources/gsound/1.0/gsound-1.0.3.tar.xz  md5 7338c295034432a6e782fd20b3d04b68
# Required: libcanberra-0.30
# Recommended: GLib-2.88.3 (with GObject Introspection) and Vala-0.56.19
# Optional: GTK-Doc-1.36.1 (for generating documentation)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
