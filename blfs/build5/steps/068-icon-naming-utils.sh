# BLFS 13.1-systemd, Chapter 28. Icons: icon-naming-utils-0.8.90 (page "icon-naming-utils")
# main: https://tango.freedesktop.org/releases/icon-naming-utils-0.8.90.tar.bz2  md5 dd8108b56130b9eedc4042df634efa66
# Required: XML-Simple-2.25
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
