# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: totem-pl-parser-3.26.7 (page "totem-pl-parser")
# main: https://download.gnome.org/sources/totem-pl-parser/3.26/totem-pl-parser-3.26.7.tar.xz  md5 5ec24e9d41984c50f84453a5fc92bafe
# Recommended: GLib-2.88.3 (with GObject Introspection), libarchive-3.8.9 , and libgcrypt-1.12.2
# Optional: CMake-4.4.2 , GTK-Doc-1.36.1 , Gvfs-1.60.2 (for some tests), LCOV , and libquvi >= 0.9.1 and libquvi-scripts - if they are installed, then lua-socket (git) is necessary for the tests
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
