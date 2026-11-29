# BLFS 13.1-systemd, Chapter 9. General Libraries: libassuan-3.0.2 (page "libassuan")
# main: https://www.gnupg.org/ftp/gcrypt/libassuan/libassuan-3.0.2.tar.bz2  md5 c6f1bf4bd2aaa79cd1635dcc070ba51a
# Required: libgpg-error-1.61
# Optional: texlive-20260301 (or install-tl-unx )
# --- block 0 ---
./configure --prefix=/usr &&
make                      &&

make -C doc html                                                       &&
makeinfo --html --no-split -o doc/assuan_nochunks.html doc/assuan.texi &&
makeinfo --plaintext       -o doc/assuan.txt           doc/assuan.texi
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: documentation in more formats, needs texlive ---
# --- block 2 ---
make install &&

install -v -dm755   /usr/share/doc/libassuan-3.0.2/html &&
install -v -m644 doc/assuan.html/* \
                    /usr/share/doc/libassuan-3.0.2/html &&
install -v -m644 doc/assuan_nochunks.html \
                    /usr/share/doc/libassuan-3.0.2      &&
install -v -m644 doc/assuan.{txt,texi} \
                    /usr/share/doc/libassuan-3.0.2
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: installs the documentation of block 1, which is not made ---
