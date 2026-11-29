# BLFS 13.1-systemd, Chapter 9. General Libraries: libical-4.0.5 (page "libical")
# main: https://github.com/libical/libical/releases/download/v4.0.5/libical-4.0.5.tar.gz  md5 9896781cc82bad3b9a2c6c1ee8177347
# Required: CMake-4.4.2
# Recommended: GLib-2.88.3 (with GObject Introspection), libxml2-2.15.3 , and Vala-0.56.19 (both required for GNOME)
# Optional: Doxygen-1.18.0 (for the API documentation), Graphviz-15.1.1 (for the API documentation), GTK-Doc-1.36.1 (for the API documentation), ICU-78.3 , PyGObject-3.56.3 (for some tests), and Berkeley DB (deprecated)
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr  \
      -D CMAKE_BUILD_TYPE=Release   \
      -D LIBICAL_STATIC=NO          \
      -D LIBICAL_BUILD_DOCS=false   \
      -D LIBICAL_GLIB_VAPI=true     \
      -D LIBICAL_JAVA_BINDINGS=OFF  \
      -D LIBICAL_GOBJECT_INTROSPECTION=true \
      .. &&
make -j1
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Doxygen and GTK-Doc ---
# --- block 2: skipped: the test suite, which is not run ---
# --- block 3 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: installs the API documentation of block 1, which is not made ---
