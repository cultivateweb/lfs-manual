# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: libgee-0.20.8 (page "libgee")
# main: https://download.gnome.org/sources/libgee/0.20/libgee-0.20.8.tar.xz  md5 e8e37df1c7a93aa5ba08be12ae7e7cad
# Required: GLib-2.88.3 (GObject Introspection recommended) and Vala-0.56.19
# Optional: LCOV
# --- block 0 ---
./configure --prefix=/usr --enable-vala &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
