# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: Mutter-50.4 (page "mutter")
# main: https://download.gnome.org/sources/mutter/50/mutter-50.4.tar.xz  md5 16e91f37bb05f67c684f3582380f86a1
# Required: at-spi2-core-2.60.6 , docutils-0.23 , gnome-settings-daemon-50.1 , graphene-1.10.8 , GTK-4.22.4 , libei-1.6.0 , libxcvt-0.1.3 , libxkbcommon-1.13.2 , and pipewire-1.6.8
# Recommended: desktop-file-utils-0.28 , GLib-2.88.3 (with GObject Introspection), libdisplay-info-0.4.0 , and startup-notification-0.12 | Recommended (Required to build the Wayland compositor): libinput-1.31.3 , Wayland-1.26.0 , wayland-protocols-1.49 , and Xwayland-24.1.13
# Optional: dbusmock-0.38.1 and GTK-3.24.52 (both required for tests), libadwaita-1.9.3 , Xorg-Server-21.1.24 (for X11 sessions, deprecated), bash-completion , sysprof , Xvfb (from Xorg-Server-21.1.24 or Xwayland-24.1.13 ), xvfb-run , and zenity (the X11 tests would only run with all of the last three
# --- block 0 ---
sed "/tests_c_args =/s/$/ + ['-U', 'G_DISABLE_ASSERT']/" -i src/tests/meson.build &&
sed "/c_args:/a '-U', 'G_DISABLE_ASSERT'," -i src/tests/cogl/unit/meson.build
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr            \
            --buildtype=release      \
            -D tests=disabled        \
            -D profiler=false        \
            -D bash_completion=false \
            ..                       &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the test suite, which is not run ---
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: example: Mutter alone as a Wayland compositor; here GNOME Shell runs it ---
# --- block 5: skipped: example: Mutter inside another Wayland session ---
