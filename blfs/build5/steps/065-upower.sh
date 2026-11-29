# BLFS 13.1-systemd, Chapter 12. System Utilities: UPower-1.91.3 (page "upower")
# main: https://gitlab.freedesktop.org/upower/upower/-/archive/v1.91.3/upower-v1.91.3.tar.bz2  md5 bf09da2eb695224e249e38077460414c
# Required: libgudev-238 and libusb-1.0.30
# Recommended: Polkit-127
# Optional (Required if building GNOME): GLib-2.88.3 (with GObject Introspection) | Optional: GTK-Doc-1.36.1 , libxslt-1.1.45 , docbook-xsl-nons-1.79.2 , PyGObject-3.56.3 , dbusmock-0.38.1 , umockdev-0.19.8 (for part of the test suite), and libimobiledevice
# --- block 0 ---
mkdir build               &&
cd    build               &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release \
      -D gtk-doc=false    \
      -D man=false        &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
