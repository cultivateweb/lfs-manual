# BLFS 13.1-systemd, Chapter 9. General Libraries: NSPR-4.40 (page "nspr")
# main: https://archive.mozilla.org/pub/nspr/releases/v4.40/src/nspr-4.40.tar.gz  md5 0c3c871158cc9af694f1f7d2b799ffd8
# --- block 0 ---
cd nspr &&

sed -i '/^RELEASE/s|^|#|' pr/src/misc/Makefile.in &&
sed -i 's|$(LIBRARY) ||'  config/rules.mk         &&

./configure --prefix=/usr   \
            --with-mozilla  \
            --with-pthreads \
            $([ $(uname -m) = x86_64 ] && echo --enable-64bit) &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
