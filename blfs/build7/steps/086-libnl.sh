# BLFS 13.1-systemd, Chapter 17. Networking Libraries: libnl-3.12.0 (page "libnl")
# main: https://github.com/thom311/libnl/releases/download/libnl3_12_0/libnl-3.12.0.tar.gz  md5 f9112ca215807fe65eecd583d8f180cc
# extra: https://github.com/thom311/libnl/releases/download/libnl3_12_0/libnl-doc-3.12.0.tar.gz  md5 befe7b001c82640f8e937c603afc7edc
# --- block 0 ---
./configure --prefix=/usr     \
            --sysconfdir=/etc \
            --disable-static  &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: API documentation, downloaded separately, optional ("If you wish") ---
