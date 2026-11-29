# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: glslang-16.5.0 (page "glslang")
# main: https://github.com/KhronosGroup/glslang/archive/16.5.0/glslang-16.5.0.tar.gz  md5 79e949d6d50cc167e7d5307afb04c41a
# Required: CMake-4.4.2 and SPIRV-Tools-1.4.357.0
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr     \
      -D CMAKE_BUILD_TYPE=Release      \
      -D ALLOW_EXTERNAL_SPIRV_TOOLS=ON \
      -D BUILD_SHARED_LIBS=ON          \
      -D GLSLANG_TESTS=ON              \
      -G Ninja .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
