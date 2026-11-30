# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-session-50.1 (page "gnome-session")
# main: https://download.gnome.org/sources/gnome-session/50/gnome-session-50.1.tar.xz  md5 0c02fd88e93b89b8cf09f80637356ca8
# Required: gnome-desktop-44.5 , json-glib-1.10.8 , Mesa-26.1.7 , Systemd-261.2 (runtime), and UPower-1.91.3
# Optional: xmlto-0.0.29 , and libxslt-1.1.45 with docbook-xml-4.5 and docbook-xsl-nons-1.79.2 (to build the documentation)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D man=false        \
            -D docbook=false    \
            ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: only "If you generated the documentation"; it is not generated ---
# --- block 3: skipped: starting GNOME without a display manager; here GDM starts it ---
