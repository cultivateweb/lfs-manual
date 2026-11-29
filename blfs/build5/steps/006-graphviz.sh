# BLFS 13.1-systemd, Chapter 11. General Utilities: Graphviz-15.1.1 (page "graphviz")
# main: https://gitlab.com/graphviz/graphviz/-/archive/15.1.1/graphviz-15.1.1.tar.bz2  md5 ec7f236467bcaeb57b69601d4913c5b7
# Required: CMake-4.4.2
# Recommended, for needed bitmap outputs: Pango-1.58.2 , with Cairo-1.18.4 , Xorg Libraries , Fontconfig-2.18.3 , libpng-1.6.58 , to generate images in bitmap SVG, postscript, PNG, and PDF formats, or to display the image on screen. The PNG output is required for building gegl-0.4.70 .
# Optional, for additional bitmap outputs: AAlib-1.4rc5 (for outputting images in ASCII art), Cups-2.4.19 (for formatting graphs for printing), Qt-6.11.2 , and WebKitGTK-2.52.5 | Optional, for additional bitmap outputs: Adding GTK+-2 with libjpeg-turbo-3.2.0 adds support for JPEG, BMP, TIF, and ICO fo
# --- block 0 ---
sed '/ORIGIN/d' -i lib/CMakeLists.txt
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      ..                           &&

sed -i '/GZIP/s/:.*$/=/' CMakeCache.txt &&

make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
