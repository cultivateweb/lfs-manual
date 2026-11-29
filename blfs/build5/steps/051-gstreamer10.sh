# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: gstreamer-1.28.6 (page "gstreamer10")
# main: https://gstreamer.freedesktop.org/src/gstreamer/gstreamer-1.28.6.tar.xz  md5 3d16d7912727ea85ab90b9e5f3bc6e8a
# Required: GLib-2.88.3 (GObject Introspection required for GNOME)
# Optional: GTK-3.24.52 (for examples), gsl-2.8 (used by one test if installed), libnsl-2.0.1 , libunwind-1.8.3 , rustc-1.97.1 (for IEEE 1588:2008 PTP clock support), Valgrind-3.27.1 , bash-completion , hotdoc , and libdw
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release \
      -D gst_debug=false  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: removes a previous version; gstreamer was not installed before ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
