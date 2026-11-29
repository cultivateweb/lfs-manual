# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libcanberra-0.30 (page "libcanberra")
# main: https://0pointer.de/lennart/projects/libcanberra/libcanberra-0.30.tar.xz  md5 34cb7e4430afaf6f447c4ebdb9b42072
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/libcanberra-0.30-wayland-1.patch
# Required: libvorbis-1.3.7
# Recommended: alsa-lib-1.2.16.1 , gstreamer-1.28.6 , and GTK-3.24.52 | Recommended Sound Theme (Run Time): sound-theme-freedesktop-0.8 , or another theme, for example from the gnome-look website
# Optional: PulseAudio-17.0 , GTK+-2 and tdb
# --- block 0 ---
patch -Np1 -i ../libcanberra-0.30-wayland-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
./configure --prefix=/usr --disable-oss &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make docdir=/usr/share/doc/libcanberra-0.30 install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
