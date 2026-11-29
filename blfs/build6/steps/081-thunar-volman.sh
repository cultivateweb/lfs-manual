# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: thunar-volman-4.20.0 (page "thunar-volman")
# main: https://archive.xfce.org/src/xfce/thunar-volman/4.20/thunar-volman-4.20.0.tar.bz2  md5 34c8e0af77ea3894db7e3d164998f9bf
# Required: Exo-4.20.0 and libgudev-238
# Recommended: libnotify-0.8.8 | Recommended Runtime Dependency: Gvfs-1.60.2
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
