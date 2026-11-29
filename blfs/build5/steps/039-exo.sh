# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: Exo-4.20.0 (page "exo")
# main: https://archive.xfce.org/src/xfce/exo/4.20/exo-4.20.0.tar.bz2  md5 f059ec3d8686d4b322c42d19ebec0366
# Required: GTK-3.24.52 , libxfce4ui-4.20.2 , and libxfce4util-4.20.1
# Optional: GTK-Doc-1.36.1
# --- block 0 ---
./configure --prefix=/usr --sysconfdir=/etc &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
