# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: Pipewire-1.6.8 (page "pipewire")
# main: https://gitlab.freedesktop.org/pipewire/pipewire/-/archive/1.6.8/pipewire-1.6.8.tar.bz2  md5 9ae75812a76951c93210a26272c90ef3
# Recommended: BlueZ-5.87 , gstreamer-1.28.6 , gst-plugins-base-1.28.6 , PulseAudio-17.0 , SBC-2.2 , v4l-utils-1.32.0 , and Wireplumber-0.5.15 (runtime)
# Optional: alsa-lib-1.2.16.1 , Avahi-0.9-rc5 , fdk-aac-2.0.3 , FFmpeg-9.0.1 , libcanberra-0.30 , libdrm-2.4.134 (for one example and libcamera support), libxcb-1.17.0 , libsndfile-1.2.2 , libusb-1.0.30 , Opus-1.6.1 , sdl2-compat-2.32.70 (for some examples), Valgrind-3.27.1 , Vulkan-Loader-1.4.357.0 ,
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..                 \
      --prefix=/usr            \
      --buildtype=release      \
      -D session-managers="[]" &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
