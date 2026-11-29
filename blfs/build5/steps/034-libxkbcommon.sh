# BLFS 13.1-systemd, Chapter 9. General Libraries: libxkbcommon-1.13.2 (page "libxkbcommon")
# main: https://github.com/lfs-book/libxkbcommon/archive/v1.13.2/libxkbcommon-1.13.2.tar.gz  md5 07f838f575d62c267cfc53eaf5ee739b
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/libxkbcommon-1.13.2-upstream_fix-1.patch
# Required: xkeyboard-config-2.48 (runtime)
# Recommended: libxcb-1.17.0 , Wayland-1.26.0 , and wayland-protocols-1.49
# Optional: Doxygen-1.18.0 (for generating the documentation) and Xvfb (from Xorg-Server-21.1.24 or Xwayland-24.1.13 )
# --- block 0 ---
patch -Np1 -i ../libxkbcommon-1.13.2-upstream_fix-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup ..             \
      --prefix=/usr        \
      --buildtype=release  \
      -D enable-docs=false &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
