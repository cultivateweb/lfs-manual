# BLFS 13.1-systemd, Chapter 13. Programming: PyGObject-3.56.3 (page "pygobject3")
# main: https://download.gnome.org/sources/pygobject/3.56/pygobject-3.56.3.tar.gz  md5 7fe8fa9ff801a010eca0f0c79f59232b
# PyGObject3 Dependencies: GLib-2.88.3 (with GObject Introspection)
# PyGObject3 Dependencies: PyCairo-1.29.1
# PyGObject3 Dependencies: GTK-4.22.4 , pep8 , pyflakes , and pytest-9.1.1
# --- block 0: skipped: removes two tests, and the test suite is not run ---
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
