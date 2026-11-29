# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: GLU-9.0.3 (page "glu")
# main: https://archive.mesa3d.org/glu/glu-9.0.3.tar.xz  md5 06a4fff9179a98ea32ef41b6d83f6b19
# Required: Mesa-26.1.7
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..              \
      --prefix=$XORG_PREFIX \
      --buildtype=release   \
      -D gl_provider=gl     \
      --default-library=shared &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
