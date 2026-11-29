# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: xdg-desktop-portal-1.22.1 (page "xdg-desktop-portal")
# main: https://github.com/flatpak/xdg-desktop-portal/releases/download/1.22.1/xdg-desktop-portal-1.22.1.tar.xz  md5 edfbfffe55a35920a303404b6c5d49a0
# Required: Fuse-3.18.2 , gdk-pixbuf-2.44.7 , json-glib-1.10.8 , pipewire-1.6.8 , and dbus-1.16.2 (at runtime). Furthermore, a backend is needed at runtime for this package to be of any use, such as xdg-desktop-portal-gtk-1.15.3 , xdg-desktop-portal-wlr-0.8.3 , xdg-desktop-portal-gnome-50.0 , and/or x
# Recommended: bubblewrap-0.11.2 and docutils-0.23 (for building the manual pages)
# Optional: GeoClue-2.8.2 (for the “ location ” portal), and pytest-9.1.1 with libportal-0.9.1 , dbusmock-0.38.1 , and umockdev-0.19.8 (for running tests) | Optional (for building the documentation): sphinx-9.1.0 with sphinxext.opengraph , sphinx_copybutton , furo , and flatpak
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release -D tests=disabled .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the test suite, which is not run ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
