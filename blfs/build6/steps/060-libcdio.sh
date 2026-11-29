# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libcdio-2.1.0 (page "libcdio")
# main: https://ftpmirror.gnu.org/libcdio/libcdio-2.1.0.tar.bz2  md5 aa7629e8f73662a762f64c444b901055
# required file: https://ftpmirror.gnu.org/libcdio/libcdio-paranoia-10.2+2.0.2.tar.bz2
# Optional: libcddb-1.3.2
# --- block 0: skipped: only "If you are building on an i686 system"; this one is x86_64 ---
# --- block 1 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
tar -xf ../libcdio-paranoia-10.2+2.0.2.tar.bz2 &&
cd libcdio-paranoia-10.2+2.0.2 &&

./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
