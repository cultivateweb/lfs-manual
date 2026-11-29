# BLFS 13.1-systemd, Chapter 4. Security: GnuPG-2.5.21 (page "gnupg2")
# main: https://www.gnupg.org/ftp/gcrypt/gnupg/gnupg-2.5.21.tar.bz2  md5 39311d55044c9548b5eb8f53466a86b5
# Required: libassuan-3.0.2 , libgcrypt-1.12.2 , libksba-1.8.0 , npth-1.8 , and OpenLDAP-2.7.0
# Recommended: GnuTLS-3.8.13 (required to communicate with keyservers using https or hkps protocol) and pinentry-1.3.3 (Run-time requirement for most of the package's functionality)
# Optional: cURL-8.21.0 , Fuse-3.18.2 , ImageMagick-7.1.2-13 (for the convert utility, used for generating the documentation), libusb-1.0.30 , an MTA , texlive-20260301 (or install-tl-unx ), fig2dev (for generating documentation), and GNU adns
# --- block 0 ---
mkdir build &&
cd    build &&

../configure --prefix=/usr        \
             --localstatedir=/var \
             --sysconfdir=/etc    \
             --docdir=/usr/share/doc/gnupg-2.5.21 &&
make &&

makeinfo --html --no-split -I doc -o doc/gnupg_nochunks.html ../doc/gnupg.texi &&
makeinfo --plaintext       -I doc -o doc/gnupg.txt           ../doc/gnupg.texi &&
make -C doc html
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: PDF documentation, needs texlive ---
# --- block 2 ---
make install &&

install -v -m755 -d /usr/share/doc/gnupg-2.5.21/html            &&
install -v -m644    doc/gnupg_nochunks.html \
                    /usr/share/doc/gnupg-2.5.21/html/gnupg.html &&
install -v -m644    ../doc/*.texi doc/gnupg.txt \
                    /usr/share/doc/gnupg-2.5.21 &&
install -v -m644    doc/gnupg.html/* \
                    /usr/share/doc/gnupg-2.5.21/html
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: installs the PDF of block 1, which is not made ---
