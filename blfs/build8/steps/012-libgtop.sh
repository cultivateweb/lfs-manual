# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: libgtop-2.41.3 (page "libgtop")
# main: https://download.gnome.org/sources/libgtop/2.41/libgtop-2.41.3.tar.xz  md5 465db9f4f695c298d9c48dcf7f32a9c0
# Required: GLib-2.88.3 (GObject Introspection recommended) and Xorg Libraries
# Optional: GTK-Doc-1.36.1
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
