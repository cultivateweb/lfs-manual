# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: Tecla-50.0 (page "tecla")
# main: https://download.gnome.org/sources/tecla/50/tecla-50.0.tar.xz  md5 cc5ae49bae10abcb02040a20e63ef26b
# Required: libadwaita-1.9.3 and libxkbcommon-1.13.2
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
