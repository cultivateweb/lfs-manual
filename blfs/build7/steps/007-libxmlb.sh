# BLFS 13.1-systemd, Chapter 9. General Libraries: libxmlb-0.3.29 (page "libxmlb")
# main: https://github.com/hughsie/libxmlb/releases/download/0.3.29/libxmlb-0.3.29.tar.xz  md5 83f87e2ce1fd6b34b25e7f5e1443293c
# Required: GLib-2.88.3 (GObject Introspection recommended)
# Optional: GTK-Doc-1.36.1 and libstemmer
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release -D gtkdoc=false .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
