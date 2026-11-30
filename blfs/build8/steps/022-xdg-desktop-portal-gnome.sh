# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: xdg-desktop-portal-gnome-50.0 (page "xdg-desktop-portal-gnome")
# main: https://download.gnome.org/sources/xdg-desktop-portal-gnome/50/xdg-desktop-portal-gnome-50.0.tar.xz  md5 6ef350f31272babbb536cc745746adad
# Required: gnome-desktop-44.5 , GTK-4.22.4 , libadwaita-1.9.3 , xdg-desktop-portal-1.22.1 , and xdg-desktop-portal-gtk-1.15.3 (at runtime)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: only for a DESTDIR install ---
