# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: SVT-AV1-4.2.0 (page "svt-av1")
# main: https://gitlab.com/AOMediaCodec/SVT-AV1/-/archive/v4.2.0/SVT-AV1-v4.2.0.tar.gz  md5 a40beb25d550ed1ddf26aa372f2dca42
# Required: CMake-4.4.2
# Recommended: NASM-3.02
# Optional: Valgrind-3.27.1
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr   \
      -D CMAKE_BUILD_TYPE=Release    \
      -D CMAKE_SKIP_INSTALL_RPATH=ON \
      -D BUILD_SHARED_LIBS=ON        \
      -W no-author -G Ninja .. &&

ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the test suite, which is not run ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
