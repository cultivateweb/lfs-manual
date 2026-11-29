# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: libheif-1.23.1 (page "libheif")
# main: https://github.com/strukturag/libheif/releases/download/v1.23.1/libheif-1.23.1.tar.gz  md5 26fd31d0591ab927ef1a638de64cb2da
# Recommended: libaom-3.14.1 , libde265-1.1.1 , and x265-4.2
# Optional: Brotli-1.2.0 , dav1d-1.5.4 , Doxygen-1.18.0 , FFmpeg-9.0.1 , gdk-pixbuf-2.44.7 , libjpeg-turbo-3.2.0 , libpng-1.6.58 , tiff-4.7.2 , libwebp-1.6.0 , OpenJPEG-2.5.4 , sdl2-compat-2.32.70 , SVT-AV1-4.2.0 , x264-20250815 , kvaaar , openh264 , openjph , uvg266 , vvdec , vvenc , and rav1e
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      -D WITH_GDK_PIXBUF=OFF       \
      -D WITH_OpenH264_DECODER=OFF \
      -G Ninja ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
