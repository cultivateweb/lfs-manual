# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: at-spi2-core-2.60.6 (page "at-spi2-core")
# main: https://download.gnome.org/sources/at-spi2-core/2.60/at-spi2-core-2.60.6.tar.xz  md5 1082626c9a82694b7900f8283b20dfac
# Required: dbus-1.16.2 , GLib-2.88.3 (GObject Introspection required for GNOME), gsettings-desktop-schemas-50.1 (Runtime), and Xorg Libraries
# Optional: Gi-DocGen-2026.1 and sphinx-9.1.0
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..                  \
      --prefix=/usr             \
      --buildtype=release       \
      -D gtk2_atk_adaptor=false &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
