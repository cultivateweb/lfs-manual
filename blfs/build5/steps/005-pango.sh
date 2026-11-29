# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: Pango-1.58.2 (page "pango")
# main: https://download.gnome.org/sources/pango/1.58/pango-1.58.2.tar.xz  md5 7b5640fd9adfa24554a88b2b9a6cd3f3
# Required: Fontconfig-2.18.3 (must be built with FreeType-2.14.3 using harfBuzz-14.3.1 ), FriBidi-1.0.16 , and GLib-2.88.3 (GObject Introspection required for GNOME)
# Recommended: Cairo-1.18.4 (built after harfBuzz-14.3.1 ) and Xorg Libraries
# Optional: docutils-0.23 (to generate manual pages), Gi-DocGen-2026.1 (to generate documentation), help2man , libthai , and sysprof
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr            \
            --buildtype=release      \
            --wrap-mode=nofallback   \
            -D introspection=enabled \
            ..                       &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: man pages, optional ---
# --- block 2: skipped: API documentation, needs Gi-DocGen ---
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
