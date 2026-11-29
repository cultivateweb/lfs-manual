# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: gst-plugins-bad-1.28.6 (page "gst10-plugins-bad")
# main: https://gstreamer.freedesktop.org/src/gst-plugins-bad/gst-plugins-bad-1.28.6.tar.xz  md5 cdc3c30609d2d235d9322a676a5d4474
# Required: gst-plugins-base-1.28.6
# Recommended: libaom-3.14.1 (for chroma subsampling outside of YUV420), libdvdread-7.1.1 , libdvdnav-7.0.0 , libva-2.24.1 , SVT-AV1-4.2.0 (only supports YUV420), SoundTouch-2.4.1
# Optional: BlueZ-5.87 , cURL-8.21.0 , faac-2.1 , FAAD2-2.11.3 , fdk-aac-2.0.3 , GTK-3.24.52 (for examples), gst-plugins-good-1.28.6 (for one test), Imath-3.2.2 , json-glib-1.10.8 , Little CMS-2.19.1 , libass-0.17.5 , libde265-1.1.1 , libexif-0.6.26 (for one test), librsvg-2.62.3 , libsndfile-1.2.2 , 
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release \
      -D gpl=enabled      &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
