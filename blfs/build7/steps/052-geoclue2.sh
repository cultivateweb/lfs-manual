# BLFS 13.1-systemd, Chapter 17. Networking Libraries: GeoClue-2.8.2 (page "geoclue2")
# main: https://gitlab.freedesktop.org/geoclue/geoclue/-/archive/2.8.2/geoclue-2.8.2.tar.bz2  md5 b40de9b467b79d0d4fad7b40dea21e04
# Required: json-glib-1.10.8 and libsoup-3.6.6
# Recommended: libnotify-0.8.8 , ModemManager-1.24.2 , and Vala-0.56.19
# Optional: Avahi-0.9-rc5 and GTK-Doc-1.36.1
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr        \
            --buildtype=release  \
            -D gtk-doc=false     \
            -D nmea-source=false \
            ..                   &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: optional: finding where the computer is with Google's service ("To use Google's Geolocation Service, an API key must be used"), through the WiFi source; the machine has no WiFi ---
