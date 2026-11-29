# BLFS 13.1-systemd, Chapter 28. Icons: gnome-icon-theme-3.12.0 (page "gnome-icon-theme")
# main: https://download.gnome.org/sources/gnome-icon-theme/3.12/gnome-icon-theme-3.12.0.tar.xz  md5 f14bed7f804e843189ffa7021141addd
# Required: GTK-3.24.52 , hicolor-icon-theme-0.18 , icon-naming-utils-0.8.90 , and Intltool-0.51.0
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
