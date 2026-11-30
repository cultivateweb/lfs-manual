# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-shell-extensions-50.3 (page "gnome-shell-extensions")
# main: https://download.gnome.org/sources/gnome-shell-extensions/50/gnome-shell-extensions-50.3.tar.xz  md5 35110b2026bef25499272e8dd8c64ea2
# Required: libgtop-2.41.3
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr .. 
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
