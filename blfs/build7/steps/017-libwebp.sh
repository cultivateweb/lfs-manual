# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: libwebp-1.6.0 (page "libwebp")
# main: https://storage.googleapis.com/downloads.webmproject.org/releases/webp/libwebp-1.6.0.tar.gz  md5 cceb6447180f961473b181c9ef38b630
# Recommended: libjpeg-turbo-3.2.0 , libpng-1.6.58 , tiff-4.7.2 , and sdl2-compat-2.32.70 (for improved 3D Acceleration)
# Optional: Freeglut-3.8.0 and giflib-6.1.3
# --- block 0 ---
./configure --prefix=/usr           \
            --enable-libwebpmux     \
            --enable-libwebpdemux   \
            --enable-libwebpdecoder \
            --enable-libwebpextras  \
            --enable-swap-16bit-csp \
            --disable-static        &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
