# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: Qpdf-12.4.0 (page "qpdf")
# main: https://github.com/qpdf/qpdf/releases/download/v12.4.0/qpdf-12.4.0.tar.gz  md5 d3156920305cafe5b554dcf36cf3cfe7
# Required: libjpeg-turbo-3.2.0
# Optional: ghostscript-10.07.1 , GnuTLS-3.8.13 , tiff-4.7.2 , sphinx-9.1.0 with sphinx_rtd_theme-3.1.0 , and texlive-20260301 or install-tl-unx
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      -D BUILD_STATIC_LIBS=OFF     \
      -D CMAKE_INSTALL_DOCDIR=/usr/share/doc/qpdf-12.4.0 \
      .. &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
