# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: SoundTouch-2.4.1 (page "soundtouch")
# main: https://www.surina.net/soundtouch/soundtouch-2.4.1.tar.gz  md5 6e8732dea92b6e65fc4ee75528ab0524
# --- block 0 ---
./bootstrap &&
./configure --prefix=/usr \
            --docdir=/usr/share/doc/soundtouch-2.4.1 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install 
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
