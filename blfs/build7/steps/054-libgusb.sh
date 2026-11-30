# BLFS 13.1-systemd, Chapter 9. General Libraries: libgusb-0.4.9 (page "libgusb")
# main: https://github.com/hughsie/libgusb/releases/download/0.4.9/libgusb-0.4.9.tar.xz  md5 354a3227334991ea4e924843c144bd82
# Required: json-glib-1.10.8 and libusb-1.0.30
# Recommended: GLib-2.88.3 (with GObject Introspection), hwdata-0.410 (for usb.ids data file, which is also required for the tests), and Vala-0.56.19
# Optional: Gi-DocGen-2026.1 and umockdev-0.19.8 (for full test coverage)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release \
      -D docs=false       &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2: skipped: the test suite, which is not run ---
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
