# BLFS 13.1-systemd, Chapter 17. Networking Libraries: libtirpc-1.3.7 (page "libtirpc")
# main: https://downloads.sourceforge.net/libtirpc/libtirpc-1.3.7.tar.bz2  md5 74f97df306b8d6149d3d9898a1d44c6e
# Optional: MIT Kerberos V5-1.22.2 for GSSAPI support
# --- block 0 ---
./configure --prefix=/usr     \
            --sysconfdir=/etc \
            --disable-static  \
            --disable-gssapi  &&

make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
