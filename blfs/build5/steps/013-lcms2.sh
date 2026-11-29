# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: Little CMS-2.19.1 (page "lcms2")
# main: https://github.com/mm2/Little-CMS/releases/download/lcms2.19.1/lcms2-2.19.1.tar.gz  md5 541978f73749499e9e0277bfe5a3c868
# Optional: libjpeg-turbo-3.2.0 and tiff-4.7.2
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
