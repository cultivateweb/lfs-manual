# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: colord-gtk-0.3.1 (page "colord-gtk")
# main: https://www.freedesktop.org/software/colord/releases/colord-gtk-0.3.1.tar.xz  md5 d436740c06e42af421384f16b2a9a0a7
# Required: colord-1.4.8 and GTK-3.24.52
# Recommended: GLib-2.88.3 (with GObject Introspection), GTK-4.22.4 , and Vala-0.56.19
# Optional: docbook-xml-5.0 , docbook-xsl-ns-1.79.2 , libxslt-1.1.45 (to build the man page), and GTK-Doc-1.36.1
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D gtk4=true        \
            -D vapi=true        \
            -D docs=false       \
            -D man=false        \
            ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the man page, needs docbook-xml-5.0, which is not installed ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
