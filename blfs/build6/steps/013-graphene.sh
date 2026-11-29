# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: Graphene-1.10.8 (page "graphene")
# main: https://download.gnome.org/sources/graphene/1.10/graphene-1.10.8.tar.xz  md5 169e3c507b5a5c26e9af492412070b81
# Required: GLib-2.88.3 (with GObject Introspection)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
