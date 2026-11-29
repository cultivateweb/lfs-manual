# BLFS 13.1-systemd, Chapter 9. General Libraries: libxml2-2.15.3 (page "libxml2")
# main: https://download.gnome.org/sources/libxml2/2.15/libxml2-2.15.3.tar.xz  md5 b7b0123654f86ebf630a5cbedaafdece
# Recommended: ICU-78.3
# Optional (for generating the documentation): Doxygen-1.18.0 and libxslt-1.1.45
# --- block 0 ---
sed -i "/'git'/,+3d" meson.build
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release \
      -D history=enabled  \
      -D icu=enabled      &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: documentation, needs Doxygen ---
# --- block 3: skipped: the test suite, which is not run ---
# --- block 4: skipped: for the test suite, which is not run ---
# --- block 5 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 5 failed: exit $rc"; exit $rc; }
# --- block 6 ---
sed "s/--static/--shared/" -i /usr/bin/xml2-config
rc=$?; [ $rc -eq 0 ] || { echo "block 6 failed: exit $rc"; exit $rc; }
