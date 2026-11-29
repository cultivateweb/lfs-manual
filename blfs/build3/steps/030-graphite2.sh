# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: Graphite2-1.3.14 (page "graphite2")
# main: https://github.com/silnrsi/graphite/releases/download/1.3.14/graphite2-1.3.14.tgz  md5 1bccb985a7da01092bfb53bb5041e836
# Required: CMake-4.4.2
# Optional: FreeType-2.14.3 , silgraphite to build the comparerender test and benchmarking tool, and if that is present, and harfBuzz-14.3.1 to add more functionality to it (this is a circular dependency, you would need to first build graphite2 without harfbuzz ). | Optional: To build the documentatio
# --- block 0 ---
sed -i '/cmptest/d' tests/CMakeLists.txt
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
sed -i '/cmake_policy(SET CMP0012 NEW)/d' CMakeLists.txt &&
sed -i 's/PythonInterp/Python3/' CMakeLists.txt          &&
find . -name CMakeLists.txt | xargs sed -i 's/VERSION 2.8.0 FATAL_ERROR/VERSION 4.0.0/'
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
sed -i '/Font.h/i #include <cstdint>' tests/featuremap/featuremaptest.cpp
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr .. &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: documentation, optional ---
# --- block 5 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 5 failed: exit $rc"; exit $rc; }
# --- block 6: skipped: documentation, optional ---
