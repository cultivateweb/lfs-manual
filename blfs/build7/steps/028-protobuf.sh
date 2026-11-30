# BLFS 13.1-systemd, Chapter 9. General Libraries: Protobuf-35.1 (page "protobuf")
# main: https://github.com/protocolbuffers/protobuf/releases/download/v35.1/protobuf-35.1.tar.gz  md5 8d1f93c3aa115cd14ab4dc00a93567c5
# Required: Abseil-cpp-20260526.0 and CMake-4.4.2
# Optional: gtest (for tests)
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr      \
      -D CMAKE_BUILD_TYPE=Release       \
      -D CMAKE_SKIP_INSTALL_RPATH=ON    \
      -D protobuf_BUILD_TESTS=OFF       \
      -D protobuf_BUILD_SHARED_LIBS=ON  \
      -G Ninja ..                       &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
