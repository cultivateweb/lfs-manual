# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: libglycin-gtk4 from glycin-2.1.5 (page "glycin-gtk4")
# main: https://download.gnome.org/sources/glycin/2.1/glycin-2.1.5.tar.xz  md5 d9224a846ad1ed964d07e1ebb48d4458
# Required: glycin-2.1.5 and GTK-4.22.4
# Recommended: Vala-0.56.19
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr               \
            --buildtype=release         \
            -D libglycin=false          \
            -D libglycin-gtk4=true      \
            -D glycin-loaders=false     \
            -D glycin-thumbnailer=false &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: documentation, needs Gi-DocGen ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
