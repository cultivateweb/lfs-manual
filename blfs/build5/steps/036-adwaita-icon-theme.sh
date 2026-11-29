# BLFS 13.1-systemd, Chapter 28. Icons: adwaita-icon-theme-50.0 (page "adwaita-icon-theme")
# main: https://download.gnome.org/sources/adwaita-icon-theme/50/adwaita-icon-theme-50.0.tar.xz  md5 a03d8d68377a88fcf06e090ba6a6ec2f
# Required: GTK-3.24.52 or GTK-4.22.4 , and librsvg-2.62.3
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
rm -rf /usr/share/icons/Adwaita/ &&
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
