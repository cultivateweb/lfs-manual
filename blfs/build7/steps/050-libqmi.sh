# BLFS 13.1-systemd, Chapter 9. General Libraries: libqmi-1.38.0 (page "libqmi")
# main: https://gitlab.freedesktop.org/mobile-broadband/libqmi/-/archive/1.38.0/libqmi-1.38.0.tar.gz  md5 4ed2c13150611007f56f84b896449d46
# Required: GLib-2.88.3 (GObject Introspection recommended) and libgudev-238
# Recommended: libmbim-1.34.0
# Optional: GTK-Doc-1.36.1 , help2man , and libqrtr-glib
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..                 \
      --prefix=/usr            \
      --buildtype=release      \
      -D bash_completion=false \
      -D qrtr=false            \
      -D man=false             &&

ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
