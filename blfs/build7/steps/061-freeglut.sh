# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: Freeglut-3.8.0 (page "freeglut")
# main: https://downloads.sourceforge.net/freeglut/freeglut-3.8.0.tar.gz  md5 ca8361b5b6a64b07795b41bd24f6a23e
# Required: CMake-4.4.2 and Mesa-26.1.7
# Recommended: GLU-9.0.3
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr        \
      -D CMAKE_BUILD_TYPE=Release         \
      -D FREEGLUT_BUILD_DEMOS=OFF         \
      -D FREEGLUT_BUILD_STATIC_LIBS=OFF   \
      -W no-author .. &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
