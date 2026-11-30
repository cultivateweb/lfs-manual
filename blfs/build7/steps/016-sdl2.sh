# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: sdl2-compat-2.32.70 (page "sdl2")
# main: https://www.libsdl.org/release/sdl2-compat-2.32.70.tar.gz  md5 ba9179f09652a6395b3673e4ce8c473b
# Required: CMake-4.4.2 and SDL3-3.4.14
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr   \
      -D CMAKE_BUILD_TYPE=Release    \
      -D CMAKE_SKIP_INSTALL_RPATH=ON \
      -D SDL2COMPAT_STATIC=OFF       \
      -D SDL2COMPAT_TESTS=OFF        \
      -W no-author -G Ninja ..       &&

ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install &&
rm -vf /usr/lib/libSDL2_test.a
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: builds the tests, which are not run ---
