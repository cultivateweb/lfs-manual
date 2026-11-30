# BLFS 13.1-systemd, Chapter 46. Printing: ghostscript-10.07.1 (page "gs")
# main: https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs10071/ghostscript-10.07.1.tar.xz  md5 9e987b203c535d3c7829e1daefb85e98
# extra: https://downloads.sourceforge.net/gs-fonts/ghostscript-fonts-std-8.11.tar.gz  md5 6865682b095f8c4500c54b285ff05ef6
# extra: https://downloads.sourceforge.net/gs-fonts/gnu-gs-fonts-other-6.0.tar.gz  md5 33457d3f37de7ef03d2eea05a9e6aa4f
# Recommended: Cups-2.4.19 (required for building the “ cups ” device backend, which is needed by cups-filters ), Fontconfig-2.18.3 (required if you are installing any of the suggested fonts), FreeType-2.14.3 , Little CMS-2.19.1 , libjpeg-turbo-3.2.0 , libpng-1.6.58 , tiff-4.7.2 , and OpenJPEG-2.5.4
# Optional: Cairo-1.18.4 , GTK-3.24.52 , libidn-1.44 , libpaper-2.2.8 , libwebp-1.6.0 , and a graphical environment
# --- block 0 ---
rm -rf freetype lcms2mt jpeg libpng openjpeg
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
rm -rf zlib &&

./configure --prefix=/usr           \
            --disable-compile-inits \
            --with-system-libtiff   \
            CFLAGS="${CFLAGS:--g -O3} -fPIC" &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the shared library libgs.so, "only used by external programs like asymptote, dvisvgm, and ImageMagick"; none of them is built ---
# --- block 3 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: installs the shared library of block 2, which is not made ---
# --- block 5 ---
mv -v /usr/share/doc/ghostscript/10.07.1 /usr/share/doc/ghostscript-10.07.1 &&
rmdir /usr/share/doc/ghostscript                                            &&
cp -r examples/ -T /usr/share/ghostscript/10.07.1/examples
rc=$?; [ $rc -eq 0 ] || { echo "block 5 failed: exit $rc"; exit $rc; }
# --- block 6: skipped: fonts, optional: "If you wish, you can download additional fonts" ---
# --- block 7: skipped: a test in an X11 session, by hand ---
