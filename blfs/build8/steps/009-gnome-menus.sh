# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-menus-3.38.1 (page "gnome-menus")
# main: https://download.gnome.org/sources/gnome-menus/3.38/gnome-menus-3.38.1.tar.xz  md5 bd89f4013689edf35a039ceb1a1b7c39
# Required: GLib-2.88.3 (GObject Introspection recommended)
# --- block 0 ---
./configure --prefix=/usr     \
            --sysconfdir=/etc \
            --disable-static  &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
