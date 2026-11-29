# BLFS 13.1-systemd, Chapter 9. General Libraries: json-c-0.19 (page "json-c")
# main: https://s3.amazonaws.com/json-c_releases/releases/json-c-0.19.tar.gz  md5 5678f1373ba51e0041b574c0411c696b
# Required: CMake-4.4.2
# Optional (for documentation): Doxygen-1.18.0 and Graphviz-15.1.1 (for dot tool)
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      -D BUILD_STATIC_LIBS=OFF     \
      .. &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: documentation, needs Doxygen ---
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: installs the documentation of block 1, which is not made ---
