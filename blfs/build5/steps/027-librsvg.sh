# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: librsvg-2.62.3 (page "librsvg")
# main: https://download.gnome.org/sources/librsvg/2.62/librsvg-2.62.3.tar.xz  md5 bf6d56ffe4cfa5426cf1a67bcabdf5ce
# Required: Cairo-1.18.4 , cargo-c-0.10.24 , and Pango-1.58.2
# Recommended: gdk-pixbuf-2.44.7 , GLib-2.88.3 (with GObject Introspection), and Vala-0.56.19
# Optional: dav1d-1.5.4 (to support embedded AVIF in SVG), docutils-0.23 (for man pages), and Gi-DocGen-2026.1 (for documentation)
# --- block 0 ---
sed -e "/OUTDIR/s|,| / 'librsvg-2.62.3', '--no-namespace-dir',|" \
    -e '/output/s|Rsvg-2.0|librsvg-2.62.3|'                      \
    -i doc/meson.build
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the test suite, which is not run ---
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
