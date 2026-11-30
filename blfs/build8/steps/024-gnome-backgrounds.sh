# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-backgrounds-50.0 (page "gnome-backgrounds")
# main: https://download.gnome.org/sources/gnome-backgrounds/50/gnome-backgrounds-50.0.tar.xz  md5 d44377b504366839bc17a70820d78413
# Required at runtime: libjxl-0.12.0
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr ..
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
