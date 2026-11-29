# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: Vulkan-Loader-1.4.357.0 (page "vulkan-loader")
# main: https://github.com/KhronosGroup/Vulkan-Loader/archive/vulkan-sdk-1.4.357.0/Vulkan-Loader-vulkan-sdk-1.4.357.0.tar.gz  md5 ce35f16bee47e9faf0a50d682a2db77d
# Required: CMake-4.4.2 , Vulkan-Headers-1.4.357.0 , and Xorg Libraries
# Recommended: Wayland-1.26.0 | Recommended (Runtime): Mesa-26.1.7 (for Vulkan drivers)
# Optional (for testing): git-2.55.0
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr   \
      -D CMAKE_BUILD_TYPE=Release    \
      -D CMAKE_SKIP_INSTALL_RPATH=ON \
      -G Ninja .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the test suite, which is not run ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
