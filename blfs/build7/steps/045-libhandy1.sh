# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: libhandy-1.8.3 (page "libhandy1")
# main: https://download.gnome.org/sources/libhandy/1.8/libhandy-1.8.3.tar.xz  md5 af586a91ff6d4093a6e7e283dfab5f7f
# Required: GTK-3.24.52
# Recommended: Vala-0.56.19
# Optional: GTK-Doc-1.36.1 and Glade
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
