# BLFS 13.1-systemd, Chapter 24. Graphical Environments: xorgproto-2025.1 (page "xorgproto")
# main: https://xorg.freedesktop.org/archive/individual/proto/xorgproto-2025.1.tar.xz  md5 15534fa6fb13a6a70afe7561c1424f3c
# Required: util-macros-1.20.2
# Optional: fop-2.11 , libxslt-1.1.45 , xmlto-0.0.29 and asciidoc-10.2.1 (to build additional documentation)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=$XORG_PREFIX .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install &&
mv -v $XORG_PREFIX/share/doc/xorgproto{,-2025.1}
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
