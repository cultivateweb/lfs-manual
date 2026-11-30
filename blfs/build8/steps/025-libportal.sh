# BLFS 13.1-systemd, Chapter 9. General Libraries: libportal-0.9.1 (page "libportal")
# main: https://github.com/flatpak/libportal/releases/download/0.9.1/libportal-0.9.1.tar.xz  md5 0c63ee25d2e2986ce4df544fe8149046
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/libportal-0.9.1-qt6.9_fixes-1.patch
# Required: GLib-2.88.3 (with GObject Introspection)
# Recommended: GTK-3.24.52 and GTK-4.22.4 | Recommended (Runtime): To make this package really useful, install xdg-desktop-portal-1.22.1 , xdg-desktop-portal-gtk-1.15.3 , xdg-desktop-portal-gnome-50.0 (if running a GNOME desktop environment), and xdg-desktop-portal-lxqt-1.4.0 (if running a LXQt deskto
# Optional: Gi-DocGen-2026.1 (for documentation), dbusmock-0.38.1 and pytest-9.1.1 (for testing), Qt-6.11.2 , and Vala-0.56.19
# --- block 0: skipped: only "If a previous version of libportal is installed"; it was not installed before ---
# --- block 1 ---
patch -Np1 -i ../libportal-0.9.1-qt6.9_fixes-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D vapi=false       \
            -D docs=false       \
            .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: API documentation, needs Gi-DocGen ---
# --- block 4 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
