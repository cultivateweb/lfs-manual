# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libde265-1.1.1 (page "libde265")
# main: https://github.com/strukturag/libde265/releases/download/v1.1.1/libde265-1.1.1.tar.gz  md5 e9a8ccb8185b5191e712b8a5fa1d1bfc
# Required: CMake-4.4.2
# Optional: sdl2-compat-2.32.70 (for YUV overlay output support of dec265 ), both Qt 5 and FFmpeg-9.0.1 (for building sherlock265 )
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      .. &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
