# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: FreeType-2.14.3 (page "freetype2")
# main: https://downloads.sourceforge.net/freetype/freetype-2.14.3.tar.xz  md5 5e78e6fdce5a61d3075e4c25e9852f84
# extra: https://downloads.sourceforge.net/freetype/freetype-doc-2.14.3.tar.xz  md5 a9a92aa403d7c1b4eed6ee452dc23305
# Recommended: harfBuzz-14.3.1 (runtime) and libpng-1.6.58
# Optional: Brotli-1.2.0 and librsvg-2.62.3 | Optional (for documentation): docwriter
# --- block 0: skipped: documentation, optional ---
# --- block 1 ---
sed -ri "s:.*(AUX_MODULES.*valid):\1:" modules.cfg &&

sed -r "s:.*(#.*SUBPIXEL_RENDERING) .*:\1:" \
    -i include/freetype/config/ftoption.h   &&

./configure --prefix=/usr            \
            --disable-static         \
            --enable-freetype-config \
            --with-harfbuzz=dynamic  &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: documentation, optional ---
