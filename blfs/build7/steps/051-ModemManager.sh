# BLFS 13.1-systemd, Chapter 12. System Utilities: ModemManager-1.24.2 (page "ModemManager")
# main: https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/archive/1.24.2/ModemManager-1.24.2.tar.gz  md5 b72860c54670f362e947edba160fa98e
# Required: libgudev-238 and libxslt-1.1.45
# Recommended: GLib-2.88.3 (with GObject Introspection), libmbim-1.34.0 , libqmi-1.38.0 , Polkit-127 , and Vala-0.56.19
# Optional: GTK-Doc-1.36.1 and PyGObject-3.56.3 (for one test)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..                 \
      --prefix=/usr            \
      --buildtype=release      \
      -D bash_completion=false \
      -D qrtr=false            &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the ModemManager daemon at boot: the machine has no modem ---
