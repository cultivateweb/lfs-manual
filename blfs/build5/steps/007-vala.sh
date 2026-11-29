# BLFS 13.1-systemd, Chapter 13. Programming: Vala-0.56.19 (page "vala")
# main: https://download.gnome.org/sources/vala/0.56/vala-0.56.19.tar.xz  md5 a2dc825de503fad703584cfb0ed50302
# Required: GLib-2.88.3 (GObject Introspection required for the tests)
# Recommended: Graphviz-15.1.1 (Required for valadoc)
# Optional: dbus-1.16.2 (Required for the tests), libxslt-1.1.45 (Required for generating the documentation), help2man , jing , and weasyprint
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
