# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: OpenJPEG-2.5.4 (page "openjpeg2")
# main: https://github.com/uclouvain/openjpeg/archive/v2.5.4/openjpeg-2.5.4.tar.gz  md5 6160de075bb5191e482bc0f024b375e4
# Required: CMake-4.4.2
# Optional: git-2.55.0 (for tests), Little CMS-2.19.1 , libpng-1.6.58 , tiff-4.7.2 , and Doxygen-1.18.0 (to build the API documentation)
# --- block 0 ---
mkdir -v build &&
cd       build &&

cmake -D CMAKE_BUILD_TYPE=Release  \
      -D CMAKE_INSTALL_PREFIX=/usr \
      -D BUILD_STATIC_LIBS=OFF ..  &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the test suite, which is not run ---
# --- block 2 ---
make install &&
cp -rv ../doc/man -T /usr/share/man
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
