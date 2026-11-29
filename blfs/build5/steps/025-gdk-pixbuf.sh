# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: gdk-pixbuf-2.44.7 (page "gdk-pixbuf")
# main: https://download.gnome.org/sources/gdk-pixbuf/2.44/gdk-pixbuf-2.44.7.tar.xz  md5 2a12da2133476b7b36fbfcadd7133315
# Required: GLib-2.88.3 (GObject Introspection required for GNOME) and shared-mime-info-2.5.1
# Recommended: docutils-0.23 and glycin-2.1.5 (circular: build gdk-pixbuf without glycin first, then build glycin with all its recommended dependencies, and rebuild gdk-pixbuf again)
# Optional: Gi-DocGen-2026.1 (to generate documentation), libavif-1.4.2 (runtime, deprecated), libjpeg-turbo-3.2.0 (deprecated), libjxl-0.12.0 (runtime, deprecated), libpng-1.6.58 (deprecated), librsvg-2.62.3 (runtime, deprecated), and tiff-4.7.2 (deprecated)
# The first of two builds: without glycin, which comes later (CIRCULAR in gen_blfs.py).
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..                \
      --prefix=/usr           \
      --buildtype=release     \
      -D png=disabled         \
      -D gif=disabled         \
      -D jpeg=disabled        \
      -D tiff=disabled        \
      -D thumbnailer=disabled \
      --wrap-mode=nofallback  \
      $(pkgconf glycin-2 || echo -D glycin=disabled) &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: only for a DESTDIR install ---
