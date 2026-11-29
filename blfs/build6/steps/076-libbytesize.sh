# BLFS 13.1-systemd, Chapter 9. General Libraries: libbytesize-2.12 (page "libbytesize")
# main: https://github.com/storaged-project/libbytesize/releases/download/2.12/libbytesize-2.12.tar.gz  md5 5314b773b20d1f3acdf3b2bf0c92549f
# Required: Pygments-2.20.0
# Optional: GTK-Doc-1.36.1 , pocketlint (python module for one test), and polib (python module for one test)
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
