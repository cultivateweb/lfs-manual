# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-tweaks-49.0 (page "gnome-tweaks")
# main: https://download.gnome.org/sources/gnome-tweaks/49/gnome-tweaks-49.0.tar.xz  md5 6c8dbfcefcc5dbab6605cc6f0df1ba62
# Required: GTK-4.22.4 , gsettings-desktop-schemas-50.1 , libadwaita-1.9.3 , libgudev-238 , PyGObject-3.56.3 , and sound-theme-freedesktop-0.8
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
