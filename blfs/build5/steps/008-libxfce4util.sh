# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: libxfce4util-4.20.1 (page "libxfce4util")
# main: https://archive.xfce.org/src/xfce/libxfce4util/4.20/libxfce4util-4.20.1.tar.bz2  md5 8e30b7735333f74d80c379e15d9da145
# Required: GLib-2.88.3 (with GObject Introspection)
# Recommended: Vala-0.56.19
# Optional: GTK-Doc-1.36.1
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
