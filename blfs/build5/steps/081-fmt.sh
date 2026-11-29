# BLFS 13.1-systemd, Chapter 9. General Libraries: fmt-12.2.0 (page "fmt")
# main: https://github.com/fmtlib/fmt/archive/12.2.0/fmt-12.2.0.tar.gz  md5 7be257d8bfad55bc9eabb1288ad895be
# Required: CMake-4.4.2
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr     \
      -D CMAKE_INSTALL_LIBDIR=/usr/lib \
      -D BUILD_SHARED_LIBS=ON          \
      -D FMT_TEST=OFF                  \
      -G Ninja ..                      &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the test suite, which is not run ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
