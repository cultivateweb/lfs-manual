# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-settings-daemon-50.1 (page "gnome-settings-daemon")
# main: https://download.gnome.org/sources/gnome-settings-daemon/50/gnome-settings-daemon-50.1.tar.xz  md5 76c9f7b0a9ef25a3ade1afc77b32e04b
# Required: alsa-lib-1.2.16.1 , Fontconfig-2.18.3 , Gcr-4.4.0.1 , GeoClue-2.8.2 , geocode-glib-3.26.4 , gnome-desktop-44.5 , libcanberra-0.30 , libgweather-4.6.0 , libnotify-0.8.8 , libwacom-2.19.1 , PulseAudio-17.0 , and UPower-1.91.3
# Recommended: colord-1.4.8 , Cups-2.4.19 , NetworkManager-1.58.1 , ModemManager-1.24.2 , nss-3.126 , and Wayland-1.26.0
# Optional (for tests): gnome-session-50.1 , Mutter-50.4 , and dbusmock-0.38.1
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
