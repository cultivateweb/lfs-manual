# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: fdk-aac-2.0.3 (page "fdk-aac")
# main: https://downloads.sourceforge.net/opencore-amr/fdk-aac-2.0.3.tar.gz  md5 f43e593991caefdce509ad837d3301bd
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
