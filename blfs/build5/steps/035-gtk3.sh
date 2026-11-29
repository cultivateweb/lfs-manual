# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: GTK-3.24.52 (page "gtk3")
# main: https://download.gnome.org/sources/gtk/3.24/gtk-3.24.52.tar.xz  md5 4dfad1e56bf8ad25dfab58add17e7146
# Required: at-spi2-core-2.60.6 , gdk-pixbuf-2.44.7 , libepoxy-1.5.10 , and Pango-1.58.2
# Recommended: adwaita-icon-theme-50.0 (at runtime; default for some gtk3 settings keys) docbook-xsl-nons-1.79.2 (for generating manual pages), hicolor-icon-theme-0.18 (needed for tests), ISO Codes-4.20.1 , libxkbcommon-1.13.2 , libxslt-1.1.45 (for generating manual pages), Wayland-1.26.0 , and waylan
# Optional: colord-1.4.8 , Cups-2.4.19 , Evince-48.4 (runtime for the print previewer), GTK-Doc-1.36.1 , libcloudproviders-0.3.6 , PyAtSpi2-2.58.2 (for tests), sassc-3.6.2 , tinysparql-3.11.1 , and PAPI
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release \
      -D man=true         \
      -D broadway_backend=true &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: only for a DESTDIR install ---
# --- block 3: skipped: only for a DESTDIR install ---
# --- block 4: skipped: example: one user's own settings of theme, icons and font ---
# --- block 5: skipped: optional: scroll bar buttons for one user ("if this functionality is desired") ---
