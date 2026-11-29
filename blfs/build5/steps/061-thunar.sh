# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: thunar-4.20.9 (page "thunar")
# main: https://archive.xfce.org/src/xfce/thunar/4.20/thunar-4.20.9.tar.bz2  md5 7d6daadb0c241ebfaed2684950a67f74
# Required: Exo-4.20.0 | Required (Runtime): hicolor-icon-theme-0.18
# Recommended: libgudev-238 and libnotify-0.8.8
# Optional: GTK-Doc-1.36.1 (for documentation), Gvfs-1.60.2 (for remote browsing and automounting), libexif-0.6.26 and tumbler-4.20.2 (runtime)
# --- block 0 ---
./configure --prefix=/usr     \
            --sysconfdir=/etc \
            --docdir=/usr/share/doc/thunar-4.20.9 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
