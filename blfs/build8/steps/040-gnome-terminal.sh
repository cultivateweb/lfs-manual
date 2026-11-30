# BLFS 13.1-systemd, Chapter 34. GNOME Applications: gnome-terminal-3.60.0 (page "gnome-terminal")
# main: https://gitlab.gnome.org/GNOME/gnome-terminal/-/archive/3.60.0/gnome-terminal-3.60.0.tar.gz  md5 fed6d01626aa09f320e806d4347d4fe6
# Required: DConf-0.49.0 , gnome-shell-50.4 , gsettings-desktop-schemas-50.1 , itstool-2.0.7 , libhandy-1.8.3 , and VTE-0.84.1
# Recommended: Nautilus-50.2.2
# Optional: appstream-glib-0.8.4 and desktop-file-utils-0.28
# --- block 0 ---
sed -i -r 's:"(/system):"/org/gnome\1:g' src/external.gschema.xml
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
