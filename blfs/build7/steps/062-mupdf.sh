# BLFS 13.1-systemd, Chapter 50. PostScript: MuPDF-1.26.12 (page "mupdf")
# main: https://www.mupdf.com/downloads/archive/mupdf-1.26.12-source.tar.gz  md5 d10eb7e1ef0f4a44f5c14a29b9d6f906
# Required: Xorg Libraries | Required (runtime): a graphical environment
# Recommended: Brotli-1.2.0 , Freeglut-3.8.0 , harfBuzz-14.3.1 , libjpeg-turbo-3.2.0 , OpenJPEG-2.5.4 , and cURL-8.21.0
# Optional: zxing-cpp-3.1.1 , xdg-utils-1.2.1 (runtime), jbig2dec , and MuJS
# --- block 0 ---
cat > user.make << EOF &&
USE_SYSTEM_BROTLI := yes
USE_SYSTEM_FREETYPE := yes
USE_SYSTEM_HARFBUZZ := yes
USE_SYSTEM_JBIG2DEC := no
USE_SYSTEM_JPEGXR := no # not used without HAVE_JPEGXR
USE_SYSTEM_LCMS2 := no # lcms2mt is strongly preferred
USE_SYSTEM_LIBJPEG := yes
USE_SYSTEM_MUJS := no # build needs source anyway
USE_SYSTEM_OPENJPEG := yes
USE_SYSTEM_ZLIB := yes
USE_SYSTEM_GLUT := yes
USE_SYSTEM_CURL := yes
USE_SYSTEM_GUMBO := no
EOF

export XCFLAGS=-fPIC                      &&
make build=release shared=yes verbose=yes &&
unset XCFLAGS
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make prefix=/usr                         \
     shared=yes                          \
     docdir=/usr/share/doc/mupdf-1.26.12 \
     install                             &&

ln -sfv libmupdf.so.26.12 /usr/lib/libmupdf.so.26 &&
ln -sfv libmupdf.so.26   /usr/lib/libmupdf.so     &&
chmod 755 /usr/lib/libmupdf.so.26.12              &&

ln -sfv mupdf-x11 /usr/bin/mupdf
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
