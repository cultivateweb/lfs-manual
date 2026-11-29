# BLFS 13.1-systemd, Chapter 24. Graphical Environments: libxcb-1.17.0 (page "libxcb")
# main: https://xorg.freedesktop.org/archive/individual/lib/libxcb-1.17.0.tar.xz  md5 96565523e9f9b701fcb35d31f1d4086e
# Required: libXau-1.0.12 and xcb-proto-1.17.0
# Recommended: libXdmcp-1.1.5 (required for Mesa-26.1.7 )
# Optional: Doxygen-1.18.0 (to generate API documentation) and libxslt-1.1.45
# --- block 0 ---
./configure $XORG_CONFIG      \
            --without-doxygen \
            --docdir='${datadir}'/doc/libxcb-1.17.0 &&
LC_ALL=en_US.UTF-8 make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: only if the package was built as a normal user; here root builds it ---
