# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-autoar-0.4.5 (page "gnome-autoar")
# main: https://download.gnome.org/sources/gnome-autoar/0.4/gnome-autoar-0.4.5.tar.xz  md5 c8028c4df62c059418d4bdcde345cbe2
# Required: libarchive-3.8.9 and GTK-3.24.52
# Recommended: Vala-0.56.19
# Optional: GTK-Doc-1.36.1 (for building documentation)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D vapi=true        \
            -D tests=true       \
            ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
