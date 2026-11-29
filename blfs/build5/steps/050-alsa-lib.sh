# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: alsa-lib-1.2.16.1 (page "alsa-lib")
# main: https://www.alsa-project.org/files/pub/lib/alsa-lib-1.2.16.1.tar.bz2  md5 c14c9f94f78f76924c13668954997a33
# recommended file: https://www.alsa-project.org/files/pub/lib/alsa-ucm-conf-1.2.16.1.tar.bz2
# Recommended (Runtime): Systemd-261.2
# Optional: Doxygen-1.18.0 and Python2
# --- block 0 ---
./configure &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Doxygen ---
# --- block 2 ---
make install &&
tar -C /usr/share/alsa --strip-components=1 -xf ../alsa-ucm-conf-1.2.16.1.tar.bz2
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: installs the API documentation of block 1, which is not made ---
