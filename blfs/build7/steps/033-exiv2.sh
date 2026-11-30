# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: Exiv2-0.28.8 (page "exiv2")
# main: https://github.com/Exiv2/exiv2/archive/v0.28.8/exiv2-0.28.8.tar.gz  md5 3f3b2d9c3e73880ea8e6bd78c67ea56a
# Required: CMake-4.4.2
# Recommended: Brotli-1.2.0 , cURL-8.21.0 , and inih-62
# Optional: libssh | Optional for documentation: Doxygen-1.18.0 , Graphviz-15.1.1 , and libxslt-1.1.45
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr   \
      -D CMAKE_BUILD_TYPE=Release    \
      -D EXIV2_ENABLE_VIDEO=yes      \
      -D EXIV2_ENABLE_WEBREADY=yes   \
      -D EXIV2_ENABLE_CURL=yes       \
      -D EXIV2_BUILD_SAMPLES=no      \
      -D CMAKE_SKIP_INSTALL_RPATH=ON \
      -G Ninja ..                    &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
