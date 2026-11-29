# BLFS 13.1-systemd, Chapter 9. General Libraries: highway-1.4.0 (page "highway")
# main: https://github.com/google/highway/archive/1.4.0/highway-1.4.0.tar.gz  md5 9d335797777e17f827c7980b8313a34b
# Required: CMake-4.4.2
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      -D BUILD_TESTING=OFF         \
      -D BUILD_SHARED_LIBS=ON      \
      -G Ninja ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
