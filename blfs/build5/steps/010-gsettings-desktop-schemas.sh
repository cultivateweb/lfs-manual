# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gsettings-desktop-schemas-50.1 (page "gsettings-desktop-schemas")
# main: https://download.gnome.org/sources/gsettings-desktop-schemas/50/gsettings-desktop-schemas-50.1.tar.xz  md5 b3851a1d2dd684f7ea1a1d032e2a7dfb
# Required: GLib-2.88.3 (with GObject Introspection)
# --- block 0 ---
sed -i -r 's:"(/system):"/org/gnome\1:g' schemas/*.in &&

mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: only for a DESTDIR install ---
