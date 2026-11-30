# BLFS 13.1-systemd, Chapter 17. Networking Libraries: libndp-1.9 (page "libndp")
# main: http://libndp.org/files/libndp-1.9.tar.gz  md5 9d486750569e7025e5d0afdcc509b93c
# --- block 0 ---
./configure --prefix=/usr        \
            --sysconfdir=/etc    \
            --localstatedir=/var \
            --disable-static     &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
