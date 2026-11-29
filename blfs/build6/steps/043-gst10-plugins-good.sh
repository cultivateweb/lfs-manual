# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: gst-plugins-good-1.28.6 (page "gst10-plugins-good")
# main: https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-1.28.6.tar.xz  md5 d84c17388909e98e7f7d81bb2717327c
# Required: gst-plugins-base-1.28.6
# Recommended: Cairo-1.18.4 , FLAC-1.5.0 , gdk-pixbuf-2.44.7 , LAME-3.100 , libsoup-3.6.6 , libvpx-1.16.0 , mpg123-1.33.7 , NASM-3.02 , and PulseAudio-17.0
# Optional: AAlib-1.4rc5 , GTK-3.24.52 (for examples), libdv-1.0.0 , Qt-6.11.2 , Speex-1.2.1 , taglib-2.3.1 , Valgrind-3.27.1 , v4l-utils-1.32.0 , Wayland-1.26.0 , alsa-oss , hotdoc , JACK , libcaca , libavc1394 , libiec61883 , libraw1394 , libshout , libsoup2 , Orc , TwoLame , and WavPack
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
