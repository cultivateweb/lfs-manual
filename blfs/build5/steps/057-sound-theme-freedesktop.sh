# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: sound-theme-freedesktop-0.8 (page "sound-theme-freedesktop")
# main: https://people.freedesktop.org/~mccann/dist/sound-theme-freedesktop-0.8.tar.bz2  md5 d7387912cfd275282d1ec94483cb2f62
# Required: Intltool-0.51.0
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
