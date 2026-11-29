# BLFS 13.1-systemd, Chapter 28. Icons: hicolor-icon-theme-0.18 (page "hicolor-icon-theme")
# main: https://icon-theme.freedesktop.org/releases/hicolor-icon-theme-0.18.tar.xz  md5 ef14f3af03bcde9ed134aad626bdbaad
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
