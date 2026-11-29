# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: glycin-2.1.5 (page "glycin")
# main: https://download.gnome.org/sources/glycin/2.1/glycin-2.1.5.tar.xz  md5 d9224a846ad1ed964d07e1ebb48d4458
# recommended patch: https://www.linuxfromscratch.org/patches/blfs/13.1/glycin-2.1.5-xorg_prefix-1.patch
# Required: bubblewrap-0.11.2 (runtime), Fontconfig-2.18.3 , GLib-2.88.3 (GObject Introspection recommended), Little CMS-2.19.1 , libseccomp-2.6.1 , and rustc-1.97.1
# Recommended: libheif-1.23.1 , libjxl-0.12.0 , librsvg-2.62.3 , and Vala-0.56.19
# Optional: Gi-DocGen-2026.1 , GTK-4.22.4 (for the test suite), and libopenraw
# --- block 0: skipped: only if Xorg is installed into /opt; here it is in /usr ---
# --- block 1 ---
sed -e "s/get_option('libglycin-gtk4')/(& or get_option('glycin-thumbnailer'))/" \
    -i meson.build
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr           \
            --buildtype=release     \
            -D libglycin-gtk4=false \
            -D tests=false ..       &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: documentation, needs Gi-DocGen ---
# --- block 4 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
