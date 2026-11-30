# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: libgxps-0.3.2 (page "libgxps")
# main: https://download.gnome.org/sources/libgxps/0.3/libgxps-0.3.2.tar.xz  md5 0527ac7c8c405445e96a5baa6019a0c3
# Required: GTK-3.24.52 , Little CMS-2.19.1 , libarchive-3.8.9 , libjpeg-turbo-3.2.0 , tiff-4.7.2 , and libxslt-1.1.45
# Optional: git-2.55.0 and GTK-Doc-1.36.1
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
