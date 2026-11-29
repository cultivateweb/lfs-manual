# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libvorbis-1.3.7 (page "libvorbis")
# main: https://downloads.xiph.org/releases/vorbis/libvorbis-1.3.7.tar.xz  md5 50902641d358135f06a8392e61c9ac77
# Required: libogg-1.3.6
# Optional: Doxygen-1.18.0 and texlive-20260301 (or install-tl-unx ) (specifically, pdflatex and htlatex) to build the PDF documentation
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&
install -v -m644 doc/Vorbis* /usr/share/doc/libvorbis-1.3.7
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
