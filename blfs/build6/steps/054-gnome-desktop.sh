# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-desktop-44.5 (page "gnome-desktop")
# main: https://download.gnome.org/sources/gnome-desktop/44/gnome-desktop-44.5.tar.xz  md5 d99550c41db721f4a7f302bd95eef5c2
# Required: gsettings-desktop-schemas-50.1 , ISO Codes-4.20.1 , libseccomp-2.6.1 , and xkeyboard-config-2.48
# Recommended: GTK-3.24.52 , GTK-4.22.4 , bubblewrap-0.11.2 (needed for thumbnailers in Nautilus), and GLib-2.88.3 (with GObject Introspection)
# Optional: itstool-2.0.7 , GTK-Doc-1.36.1 , and libxkbcommon-1.13.2
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr         \
            --buildtype=release   \
            -D desktop_docs=false \
            ..                    &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
