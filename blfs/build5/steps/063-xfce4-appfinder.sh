# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: xfce4-appfinder-4.20.0 (page "xfce4-appfinder")
# main: https://archive.xfce.org/src/xfce/xfce4-appfinder/4.20/xfce4-appfinder-4.20.0.tar.bz2  md5 e60f6c2521a985c6cfe09057d4fb2d69
# Required: Garcon-4.20.0
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
