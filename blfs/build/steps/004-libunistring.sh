# BLFS 13.1-systemd, Chapter 9. General Libraries: libunistring-1.4.2 (page "libunistring")
# main: https://ftpmirror.gnu.org/libunistring/libunistring-1.4.2.tar.xz  md5 e033195d90d0803063f3fecc77148124
# Optional: texlive-20260301 (or install-tl-unx ) (to rebuild the documentation)
# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/libunistring-1.4.2 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
