# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-user-docs-50.4 (page "gnome-user-docs")
# main: https://download.gnome.org/sources/gnome-user-docs/50/gnome-user-docs-50.4.tar.xz  md5 d629c3a0542d3a7403259e6a695cc477
# Required: itstool-2.0.7 and libxml2-2.15.3
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
