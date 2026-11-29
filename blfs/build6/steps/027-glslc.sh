# BLFS 13.1-systemd, Chapter 11. General Utilities: glslc from shaderc-2026.3 (page "glslc")
# main: https://github.com/google/shaderc/archive/v2026.3/shaderc-2026.3.tar.gz  md5 5ce02d42b02a77e6165dbc476d1a334c
# Required: CMake-4.4.2 , Glslang-16.5.0 , and SPIRV-Tools-1.4.357.0
# --- block 0 ---
sed '/build-version/d'   -i glslc/CMakeLists.txt            &&
sed '/third_party/d'     -i CMakeLists.txt                  &&
sed 's|SPIRV|glslang/&|' -i libshaderc_util/src/compiler.cc &&

echo '"2026.3"' > glslc/src/build-version.inc
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      -D SHADERC_SKIP_TESTS=ON     \
      -G Ninja ..
ninja glslc/glslc
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
install -vm755 glslc/glslc /usr/bin
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
