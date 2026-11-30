# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: libavif-1.4.2 (page "libavif")
# main: https://github.com/AOMediaCodec/libavif/archive/v1.4.2/libavif-1.4.2.tar.gz  md5 10007cf6a4d1cb7304146161e5ebf4da
# Required: dav1d-1.5.4 and SVT-AV1-4.2.0 (only supports YUV420)
# Recommended: libaom-3.14.1 (for chroma subsampling outside YUV420)
# Optional: gdk-pixbuf-2.44.7 , gtest , libyuv , and rav1e
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      -D AVIF_CODEC_AOM=SYSTEM     \
      -D AVIF_CODEC_DAV1D=SYSTEM   \
      -D AVIF_CODEC_SVT=SYSTEM     \
      -D AVIF_BUILD_GDK_PIXBUF=OFF \
      -D AVIF_LIBYUV=OFF           \
      -G Ninja .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the test suite, which is not run ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
