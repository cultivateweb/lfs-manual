# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: libepoxy-1.5.10 (page "libepoxy")
# main: https://download.gnome.org/sources/libepoxy/1.5/libepoxy-1.5.10.tar.xz  md5 10c635557904aed5239a4885a7c4efb7
# Required: Mesa-26.1.7
# Optional: Doxygen-1.18.0 (for documentation)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
