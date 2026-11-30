# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gweather-locations-2026.2 (page "gweather-locations")
# main: https://download.gnome.org/sources/gweather-locations/2026/gweather-locations-2026.2.tar.xz  md5 6d600c6af383b611a17e5828adca81a9
# Required: PyGObject-3.56.3
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
