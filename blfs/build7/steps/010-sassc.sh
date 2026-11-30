# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: sassc-3.6.2 (page "sassc")
# main: https://github.com/sass/sassc/archive/3.6.2/sassc-3.6.2.tar.gz  md5 4c3b06ce2979f2a9f0a35093e501d8bb
# extra: https://github.com/sass/libsass/archive/3.6.6/libsass-3.6.6.tar.gz  md5 afda97284d75a030cabadf5b9f998a3b
# --- block 0 ---
tar -xf ../libsass-3.6.6.tar.gz &&
pushd libsass-3.6.6 &&

autoreconf -fi &&

./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
popd &&
autoreconf -fi &&

./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
