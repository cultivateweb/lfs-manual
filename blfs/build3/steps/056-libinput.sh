# BLFS 13.1-systemd, Chapter 24. Graphical Environments: libinput-1.31.3 (page "libinput")
# main: https://gitlab.freedesktop.org/libinput/libinput/-/archive/1.31.3/libinput-1.31.3.tar.gz  md5 022aa3838b0cf8b932c0e4a4dbeac150
# libinput Dependencies: libevdev-1.13.6 and mtdev-1.1.7
# libinput Dependencies: Valgrind-3.27.1 (to run the tests), GTK-3.24.52 (to build the GUI event viewer), libunwind-1.8.3 (required for tests), libwacom-2.19.1 , Doxygen-1.18.0 , Graphviz-15.1.1 , Lua-5.4.8 , recommonmark-0.7.1 , and sphinx_rtd_theme-3.1.0 (required to build documentation), pyparsing-
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..              \
      --prefix=$XORG_PREFIX \
      --buildtype=release   \
      -D debug-gui=false    \
      -D tests=false        \
      -D libwacom=false     \
      -D udev-dir=/usr/lib/udev &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: documentation, only with -D documentation=true ---
