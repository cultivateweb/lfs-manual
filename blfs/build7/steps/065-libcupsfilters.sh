# BLFS 13.1-systemd, Chapter 46. Printing: libcupsfilters-2.1.1 (page "libcupsfilters")
# main: https://github.com/OpenPrinting/libcupsfilters/releases/download/2.1.1/libcupsfilters-2.1.1.tar.xz  md5 1e3144c242e7ddcee112d41c79266885
# Required: Cups-2.4.19 , GLib-2.88.3 , ghostscript-10.07.1 , mupdf-1.26.12 , Little CMS-2.19.1 , pdfio-1.6.4 , Poppler-26.08.0 , and Qpdf-12.4.0
# Recommended: Dejavu fonts (the build fails if they are not installed, although they are only required for the tests), libexif-0.6.26 , libjpeg-turbo-3.2.0 , libpng-1.6.58 , and tiff-4.7.2
# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --docdir=/usr/share/doc/libcupsfilters-2.1.1 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
