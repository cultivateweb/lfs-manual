# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: GTK-4.22.4 (page "gtk4")
# main: https://download.gnome.org/sources/gtk/4.22/gtk-4.22.4.tar.xz  md5 2420b9b289937c1c9f97332470db1889
# Required: gdk-pixbuf-2.44.7 , graphene-1.10.8 , ISO Codes-4.20.1 , libepoxy-1.5.10 , librsvg-2.62.3 , libxkbcommon-1.13.2 , Pango-1.58.2 , PyGObject-3.56.3 , and wayland-protocols-1.49
# Recommended: adwaita-icon-theme-50.0 (runtime, default for some gtk4 settings keys), gst-plugins-bad-1.28.6 , glslc from shaderc-2026.3 , gst-plugins-good-1.28.6 (runtime, built with libvpx-1.16.0 ), hicolor-icon-theme-0.18 (needed for tests and for defaults), Vulkan-Loader-1.4.357.0 , and xdg-deskt
# Optional: Avahi-0.9-rc5 (for some tests), colord-1.4.8 , Cups-2.4.19 , docutils-0.23 , Evince-48.4 (runtime for the print previewer), Gi-DocGen-2026.1 , Highlight-4.21 (runtime, only used by gtk4-demo for syntax highlighting of demo source code), libcloudproviders-0.3.6 , sassc-3.6.2 , tinysparql-3.
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr            \
            --buildtype=release      \
            -D broadway-backend=true \
            -D introspection=enabled \
            -D vulkan=enabled        \
            .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2: skipped: the test suite, which is not run ---
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: example: one user's own settings of theme, icons and font ---
