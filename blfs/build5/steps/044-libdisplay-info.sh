# BLFS 13.1-systemd, Chapter 9. General Libraries: libdisplay-info-0.4.0 (page "libdisplay-info")
# main: https://gitlab.freedesktop.org/emersion/libdisplay-info/-/releases/0.4.0/downloads/libdisplay-info-0.4.0.tar.xz  md5 af9f07493bd5ff560a98b95ea4c5c129
# Required: hwdata-0.410
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
