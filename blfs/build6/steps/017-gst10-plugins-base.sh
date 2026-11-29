# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: gst-plugins-base-1.28.6 (page "gst10-plugins-base")
# main: https://gstreamer.freedesktop.org/src/gst-plugins-base/gst-plugins-base-1.28.6.tar.xz  md5 cd0b2bd13e8196d5bfb20459c12a5d9b
# Required: gstreamer-1.28.6
# Recommended: alsa-lib-1.2.16.1 , CDParanoia-III-10.2 (for building the CDDA plugin), GLib-2.88.3 (with GObject Introspection), ISO Codes-4.20.1 , libgudev-238 , libjpeg-turbo-3.2.0 , libogg-1.3.6 , libpng-1.6.58 , libvorbis-1.3.7 , Mesa-26.1.7 , Pango-1.58.2 , wayland-protocols-1.49 , and Xorg Libra
# Optional: graphene-1.10.8 , GTK-3.24.52 (for examples), Opus-1.6.1 , sdl2-compat-2.32.70 , Valgrind-3.27.1 , hotdoc , libtheora , libvisual , Orc , and Tremor
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..               \
      --prefix=/usr          \
      --buildtype=release    \
      --wrap-mode=nodownload &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
