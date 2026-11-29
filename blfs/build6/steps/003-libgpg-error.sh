# BLFS 13.1-systemd, Chapter 9. General Libraries: libgpg-error-1.61 (page "libgpg-error")
# main: https://www.gnupg.org/ftp/gcrypt/libgpg-error/libgpg-error-1.61.tar.bz2  md5 c89a8c6825cb64c527d5c1c0fb36f245
# --- block 0 ---
./configure --prefix=/usr --sysconfdir=/etc &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&
install -v -m644 -D README /usr/share/doc/libgpg-error-1.61/README
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
