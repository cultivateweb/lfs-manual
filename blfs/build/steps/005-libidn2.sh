# BLFS 13.1-systemd, Chapter 9. General Libraries: libidn2-2.3.8 (page "libidn2")
# main: https://ftpmirror.gnu.org/libidn/libidn2-2.3.8.tar.gz  md5 a8e113e040d57a523684e141970eea7a
# Recommended: libunistring-1.4.2
# Optional: git-2.55.0 and GTK-Doc-1.36.1
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
