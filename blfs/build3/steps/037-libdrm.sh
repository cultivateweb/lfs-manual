# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: Libdrm-2.4.134 (page "libdrm")
# main: https://dri.freedesktop.org/libdrm/libdrm-2.4.134.tar.xz  md5 0e70607bb5c2f7ecbc411e6a2fab8b22
# Recommended: Xorg Libraries (for Intel KMS API support required by Mesa)
# Optional: Cairo-1.18.4 (for tests), CMake-4.4.2 (could be used to find dependencies without pkgconfig files), docbook-xml-4.5 , docbook-xsl-nons-1.79.2 , docutils-0.23 , and libxslt-1.1.45 (to build manual pages), libatomic_ops-7.10.0 (required by architectures without native atomic operations), Val
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=$XORG_PREFIX \
            --buildtype=release   \
            -D udev=true          \
            -D valgrind=disabled  \
            ..                    &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
