# BLFS 13.1-systemd, Chapter 24. Graphical Environments: Mesa-26.1.7 (page "mesa")
# main: https://mesa.freedesktop.org/archive/mesa-26.1.7.tar.xz  md5 1a3ea044abc823e2db8c6041e5adcc4f
# recommended patch: https://www.linuxfromscratch.org/patches/blfs/13.1/mesa-add_xdemos-5.patch
# Required: Xorg Libraries , libdrm-2.4.134 , Mako-1.4.1 , and PyYAML-6.0.3
# Recommended: Glslang-16.5.0 (required for Vulkan support) libva-2.24.1 (to provide VA-API support for some gallium drivers. Note that there is a circular dependency. You must build libva first without mesa's EGL and GLX support, install this package, and rebuild libva ) LLVM-22.1.8 (required for the
# Optional: libdisplay-info-0.4.0 , libunwind-1.8.3 , lm-sensors-3-6-2 , Valgrind-3.27.1 , mesa-demos (provides more than 300 extra demos to test Mesa ; this includes the same programs added by the patch above), libglvnd (provides OpenGL libraries), mesa-libclc , and OpenCL-ICD-Loader
# Built again (AGAIN in gen_blfs.py): the page Vulkan-Loader: "If this package is being installed on a system where Mesa has already been installed previously, please rebuild Mesa-26.1.7 after this package to install Vulkan graphics drivers".
# --- block 0: skipped: finds out the video card to choose the drivers; it is known here: the standard VGA card of QEMU (scripts/run-lfs.sh), and pciutils is not built ---
# --- block 1 ---
patch -Np1 -i ../mesa-add_xdemos-5.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 (changed) ---
# changed: only x11: "in BLFS currently only Gnome and KDE can use wayland. If you are not going to use one of those desktop environments then you probably only want x11"
# changed: only llvmpipe: QEMU's standard VGA card has no 3D driver, and llvmpipe is "using CPU for 3D rasterization ... it should be only used if the GPU is not supported by other drivers"
# changed: only swrast, "for using the CPU for 3D rasterization ... it should be only used if the GPU is not supported by other drivers": QEMU's standard VGA card has no 3D driver
mkdir build &&
cd    build &&

meson setup ..                 \
      --prefix=$XORG_PREFIX    \
      --buildtype=release      \
      -D platforms=x11 \
      -D gallium-drivers=llvmpipe  \
      -D vulkan-drivers=swrast   \
      -D valgrind=disabled     \
      -D video-codecs=all      \
      -D libunwind=disabled    &&

ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: the test suite, which is not run ---
# --- block 4 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5: skipped: documentation, optional ---
