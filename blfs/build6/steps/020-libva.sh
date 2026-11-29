# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libva-2.24.1 (page "libva")
# main: https://github.com/intel/libva/archive/2.24.1/libva-2.24.1.tar.gz  md5 6de86c7c9d47963108c52a51af9ac191
# Required: Xorg build environment and libdrm-2.4.134
# Recommended: Mesa-26.1.7
# Optional: Doxygen-1.18.0 , Wayland-1.26.0 , and intel-gpu-tools
# --- block 0 ---
cd build &&

meson setup --prefix=$XORG_PREFIX --buildtype=release &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
