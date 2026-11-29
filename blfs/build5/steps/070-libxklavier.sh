# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: libxklavier-5.4 (page "libxklavier")
# main: https://people.freedesktop.org/~svu/libxklavier-5.4.tar.bz2  md5 13af74dcb6011ecedf1e3ed122bd31fa
# Required: GLib-2.88.3 (GObject Introspection recommended), ISO Codes-4.20.1 , libxml2-2.15.3 and Xorg Libraries
# Optional: GTK-Doc-1.36.1 and Vala-0.56.19
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
