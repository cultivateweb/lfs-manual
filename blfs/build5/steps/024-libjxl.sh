# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: libjxl-0.12.0 (page "libjxl")
# main: https://github.com/libjxl/libjxl/archive/v0.12.0/libjxl-0.12.0.tar.gz  md5 a0fd3ac7b474525dadb99bbcb5d814f9
# Required: Brotli-1.2.0 , CMake-4.4.2 , giflib-6.1.3 , highway-1.4.0 , Little CMS-2.19.1 , libjpeg-turbo-3.2.0 , and libpng-1.6.58
# Optional: asciidoc-10.2.1 (for man pages), Doxygen-1.18.0 and Graphviz-15.1.1 (for documentation), gdk-pixbuf-2.44.7 (for the plugin), Java-21.0.10 (for the JAR), libavif-1.4.2 , libwebp-1.6.0 , gtest , OpenEXR , sjpeg , and skcms
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr             \
      -D CMAKE_BUILD_TYPE=Release              \
      -D BUILD_TESTING=OFF                     \
      -D BUILD_SHARED_LIBS=ON                  \
      -D JPEGXL_ENABLE_SKCMS=OFF               \
      -D JPEGXL_ENABLE_SJPEG=OFF               \
      -D JPEGXL_ENABLE_PLUGINS=OFF             \
      -D JPEGXL_INSTALL_JARDIR=/usr/share/java \
      -G Ninja ..                              &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
