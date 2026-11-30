# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: libadwaita-1.9.3 (page "libadwaita1")
# main: https://download.gnome.org/sources/libadwaita/1.9/libadwaita-1.9.3.tar.xz  md5 a7e9c57bec541b5032ae02f969d19fe5
# Required: AppStream-1.1.6 , GTK-4.22.4 , and sassc-3.6.2
# Recommended: Vala-0.56.19
# Optional: Gi-DocGen-2026.1 and xdg-desktop-portal-1.22.1 (for two tests)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
