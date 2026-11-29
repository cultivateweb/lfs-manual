# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: xdg-desktop-portal-gtk-1.15.3 (page "xdg-desktop-portal-gtk")
# main: https://github.com/flatpak/xdg-desktop-portal-gtk/releases/download/1.15.3/xdg-desktop-portal-gtk-1.15.3.tar.xz  md5 2d6e2ad2953c386a1db11618fa3803b0
# Required: GTK-3.24.52 and xdg-desktop-portal-1.22.1
# Recommended: gnome-desktop-44.5 (for compiling more portal interfaces)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
