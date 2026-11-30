# BLFS 13.1-systemd, Chapter 13. Programming: blueprint-compiler-0.22.2 (page "blueprint-compiler")
# main: https://download.gnome.org/sources/blueprint-compiler/0.22/blueprint-compiler-0.22.2.tar.xz  md5 96b2ac7e1300c02a8e62f56048e27033
# blueprint-compiler Dependencies: PyGObject-3.56.3
# blueprint-compiler Dependencies: GTK-4.22.4 | blueprint-compiler Dependencies: sphinx-9.1.0
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
