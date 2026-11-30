# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-bluetooth-47.2 (page "gnome-bluetooth")
# main: https://download.gnome.org/sources/gnome-bluetooth/47/gnome-bluetooth-47.2.tar.xz  md5 8b4677d6693a6619f28d97a895f1b3be
# Required: gsound-1.0.3 , GTK-4.22.4 , libnotify-0.8.8 , and UPower-1.91.3
# Recommended: GLib-2.88.3 (with GObject Introspection) and libadwaita-1.9.3
# Optional: GTK-Doc-1.36.1 and dbusmock-0.38.1 | Optional at Runtime: BlueZ-5.87
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
