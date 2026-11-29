# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: Xfconf-4.20.0 (page "xfconf")
# main: https://archive.xfce.org/src/xfce/xfconf/4.20/xfconf-4.20.0.tar.bz2  md5 ca596ff0a9be7fa655bb09cb05458644
# Required: libxfce4util-4.20.1
# Optional: GTK-Doc-1.36.1 and Vala-0.56.19
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
