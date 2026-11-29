# BLFS 13.1-systemd, Chapter 9. General Libraries: simdutf-9.0.0 (page "simdutf")
# main: https://github.com/simdutf/simdutf/archive/v9.0.0/simdutf-9.0.0.tar.gz  md5 a20af35e2a7c9737d97b7beae96e7146
# Required: CMake-4.4.2
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr  \
      -D CMAKE_BUILD_TYPE=Release   \
      -D BUILD_SHARED_LIBS=ON       \
      -G Ninja ..                   &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
