# BLFS 13.1-systemd, Chapter 11. General Utilities: desktop-file-utils-0.28 (page "desktop-file-utils")
# main: https://www.freedesktop.org/software/desktop-file-utils/releases/desktop-file-utils-0.28.tar.xz  md5 dec5d7265c802db1fde3980356931b7b
# Required: GLib-2.88.3
# Optional: Emacs-31.1
# --- block 0: skipped: for an upgrade from an older version; it was not installed before ---
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
install -vdm755 /usr/share/applications &&
update-desktop-database /usr/share/applications
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
