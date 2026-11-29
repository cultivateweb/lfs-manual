# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libaom-3.14.1 (page "libaom")
# main: https://storage.googleapis.com/aom-releases/libaom-3.14.1.tar.gz  md5 4a689bbc27ec095d253ed8d241077ad5
# Recommended: yasm-1.3.0 (or NASM-3.02 )
# Optional: Doxygen-1.18.0
# --- block 0 ---
sed -i 's/aom aom_static/aom/' cmake/aom_install.cmake
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir aom-build &&
cd    aom-build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      -D BUILD_SHARED_LIBS=1       \
      -D ENABLE_DOCS=no            \
      -G Ninja .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
