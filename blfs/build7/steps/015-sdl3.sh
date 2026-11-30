# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: SDL3-3.4.14 (page "sdl3")
# main: https://www.libsdl.org/release/SDL3-3.4.14.tar.gz  md5 32968d1180d29903e70cd3f7fc38470b
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/SDL3-3.4.14-upstream_fixes-1.patch
# Required: CMake-4.4.2
# Recommended: alsa-lib-1.2.16.1 , libusb-1.0.30 , libxkbcommon-1.13.2 , Mesa-26.1.7 , pipewire-1.6.8 , PulseAudio-17.0 , Vulkan-Loader-1.4.357.0 , wayland-protocols-1.49 , and Xorg Libraries (if those are not present, the corresponding modules are not built)
# Optional: ibus-1.5.34 , jack , and sndio
# --- block 0 ---
patch -Np1 -i ../SDL3-3.4.14-upstream_fixes-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      -D SDL_TEST_LIBRARY=OFF      \
      -D SDL_STATIC=OFF            \
      -D SDL_RPATH=OFF             \
      -W no-author -G Ninja ..     &&

ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: builds the tests, which are not run ---
