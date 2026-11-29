# BLFS 13.1-systemd, Chapter 9. General Libraries: fast_float-8.2.10 (page "fast_float")
# main: https://github.com/fastfloat/fast_float/archive/v8.2.10/fast_float-8.2.10.tar.gz  md5 ddcf64ffe15f1e1ed964a355db7a04f3
# Required: CMake-4.4.2
# Optional: git-2.55.0 (for downloading some tests) and doctest
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      -G Ninja ..
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
