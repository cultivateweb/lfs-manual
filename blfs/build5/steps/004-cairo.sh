# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: Cairo-1.18.4 (page "cairo")
# main: https://www.cairographics.org/releases/cairo-1.18.4.tar.xz  md5 db575fb41bbda127e0147e401f36f8ac
# Required: libpng-1.6.58 and Pixman-0.46.4
# Recommended: Fontconfig-2.18.3 , GLib-2.88.3 (required for most GUIs), and Xorg Libraries
# Optional: ghostscript-10.07.1 , GTK-Doc-1.36.1 , libdrm-2.4.134 , librsvg-2.62.3 , libxml2-2.15.3 , LZO-2.10 , Poppler-26.08.0 , Valgrind-3.27.1 , GTK+-2 , and libspectre
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
