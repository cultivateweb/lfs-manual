# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gexiv2-0.16.2 (page "gexiv2")
# main: https://download.gnome.org/sources/gexiv2/0.16/gexiv2-0.16.2.tar.xz  md5 ed530cddf2f30e1903e983e5542262f9
# Required: Exiv2-0.28.8
# Recommended: Vala-0.56.19
# Optional: GTK-Doc-1.36.1 (for documentation)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the test suite, which is not run ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
