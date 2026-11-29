# BLFS 13.1-systemd, Chapter 36. Xfce Applications: xfce4-terminal-1.2.0 (page "xfce4-terminal")
# main: https://archive.xfce.org/src/apps/xfce4-terminal/1.2/xfce4-terminal-1.2.0.tar.xz  md5 1662d52f7ffdcfde7c4ef76fd2358947
# Required: libxfce4ui-4.20.2 and VTE-0.84.1
# Optional: gtk-layer-shell
# --- block 0 ---
sed -e '570i #ifdef HAVE_GTK_LAYER_SHELL' \
    -e '574a #endif'                      \
    -i  terminal/terminal-window-dropdown.c
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup ..      \
      --prefix=/usr \
      --buildtype=release &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
