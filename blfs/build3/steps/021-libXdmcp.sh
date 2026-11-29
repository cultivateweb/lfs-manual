# BLFS 13.1-systemd, Chapter 24. Graphical Environments: libXdmcp-1.1.5 (page "libXdmcp")
# main: https://www.x.org/pub/individual/lib/libXdmcp-1.1.5.tar.xz  md5 ce0af51de211e4c99a111e64ae1df290
# Required: xorgproto-2025.1
# Optional: xmlto-0.0.29 , fop-2.11 , libxslt-1.1.45 , and Xorg-SGML-doctools (for documentation)
# --- block 0 ---
./configure $XORG_CONFIG --docdir='${datadir}'/doc/libXdmcp-1.1.5 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
