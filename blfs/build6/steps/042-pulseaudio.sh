# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: PulseAudio-17.0 (page "pulseaudio")
# main: https://www.freedesktop.org/software/pulseaudio/releases/pulseaudio-17.0.tar.xz  md5 c4a3596a26ff4b9dcd0c394dd1d4f8ee
# Required: libsndfile-1.2.2
# Recommended: alsa-lib-1.2.16.1 , dbus-1.16.2 , GLib-2.88.3 , Speex-1.2.1 , XML-Parser-2.59 , and Xorg Libraries
# Optional: Avahi-0.9-rc5 , BlueZ-5.87 , Doxygen-1.18.0 (for documentation), fftw-3.3.11 , gst-plugins-base-1.28.6 , GTK-3.24.52 , libsamplerate-0.2.2 , SBC-2.2 (Bluetooth support), Valgrind-3.27.1 , check (for testing), JACK , libasyncns , LIRC , ORC , soxr , TDB , and WebRTC AudioProcessing
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D database=gdbm    \
            -D doxygen=false    \
            -D bluez5=disabled  \
            -D tests=false      \
            ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
rm /usr/share/dbus-1/system.d/pulseaudio-system.conf
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
