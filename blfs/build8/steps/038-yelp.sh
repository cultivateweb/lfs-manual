# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: Yelp-49.2 (page "yelp")
# main: https://download.gnome.org/sources/yelp/49/yelp-49.2.tar.xz  md5 c6a34efa877d8b37a3dbc3cde60b9dd5
# Required: gsettings-desktop-schemas-50.1 , libadwaita-1.9.3 , WebKitGTK-2.52.5 , and yelp-xsl-49.0
# Recommended: desktop-file-utils-0.28
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
update-desktop-database
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
