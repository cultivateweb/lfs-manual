# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: tiff-4.7.2 (page "tiff")
# main: https://download.osgeo.org/libtiff/tiff-4.7.2.tar.gz  md5 a2a65ea450b8f469c667128848ffebfc
# Recommended: CMake-4.4.2
# Optional: Freeglut-3.8.0 (required for tiffgt ), libjpeg-turbo-3.2.0 , sphinx-9.1.0 , libwebp-1.6.0 , JBIG-KIT , and LERC
# --- block 0 ---
mkdir -p tiff-build &&
cd       tiff-build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      -W no-author -G Ninja ..
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install &&
mv -v /usr/share/doc/tiff{,-4.7.2}
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
