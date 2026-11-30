# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-shell-50.4 (page "gnome-shell")
# main: https://download.gnome.org/sources/gnome-shell/50/gnome-shell-50.4.tar.xz  md5 4ab5141867b8639e793aa66fb38dc066
# Required: evolution-data-server-3.60.2 , Gcr-4.4.0.1 , Gjs-1.88.1 , gnome-desktop-44.5 , ibus-1.5.34 , Mutter-50.4 , Polkit-127 , and startup-notification-0.12 | Required Runtime Dependencies: adwaita-icon-theme-50.0 , DConf-0.49.0 , GDM-50.2 , libgweather-4.6.0 , libnma-1.10.6 , and Systemd-261.2
# Recommended: desktop-file-utils-0.28 , gnome-autoar-0.4.5 , gnome-bluetooth-47.2 , gst-plugins-base-1.28.6 , NetworkManager-1.58.1 , and power-profiles-daemon-0.30 | Recommended Runtime Dependencies: gnome-menus-3.38.1
# Optional: GTK-Doc-1.36.1 and bash-completion
# --- block 0 ---
sed -e '/(ICalProperty/s/ICalProperty/const &/' \
    -i src/calendar-server/gnome-shell-calendar-server.c
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D tests=false      \
            ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the test suite, which is not run ---
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
