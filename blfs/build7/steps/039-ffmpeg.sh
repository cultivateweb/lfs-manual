# BLFS 13.1-systemd, Chapter 44. Video Utilities: FFmpeg-9.0.1 (page "ffmpeg")
# main: https://ffmpeg.org/releases/ffmpeg-9.0.1.tar.xz  md5 3ed2aab5ce5d18a3c5e0d22d8ca3fadb
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/ffmpeg-9.0.1-chromium_method-1.patch
# Recommended: dav1d-1.5.4 , libaom-3.14.1 (for chroma subsampling outside of YUV420), libass-0.17.5 , fdk-aac-2.0.3 , FreeType-2.14.3 , LAME-3.100 , libvorbis-1.3.7 , libvpx-1.16.0 , Opus-1.6.1 , SVT-AV1-4.2.0 (only supports YUV420), x264-20250815 , x265-4.2 , and NASM-3.02 | Recommended for desktop 
# Optional: Doxygen-1.18.0 , Fontconfig-2.18.3 , FriBidi-1.0.16 , frei0r-3.4.0 , libcdio-2.1.0 (to identify and play CDs), libdrm-2.4.134 (for “ kmsgrab ” input), libjxl-0.12.0 , libplacebo-7.360.1 (for hardware accelerated color spaces and HDR tonemapping), libwebp-1.6.0 , OpenJPEG-2.5.4 , GnuTLS-3.8
# --- block 0 ---
patch -Np1 -i ../ffmpeg-9.0.1-chromium_method-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
./configure --prefix=/usr        \
            --enable-gpl         \
            --enable-version3    \
            --enable-nonfree     \
            --disable-static     \
            --enable-shared      \
            --disable-debug      \
            --enable-libaom      \
            --enable-libass      \
            --enable-libfdk-aac  \
            --enable-libfreetype \
            --enable-libmp3lame  \
            --enable-libopus     \
            --enable-libvorbis   \
            --enable-libvpx      \
            --enable-libx264     \
            --enable-libx265     \
            --enable-openssl     \
            --enable-libdav1d    \
            --enable-libsvtav1   \
            --ignore-tests=enhanced-flv-av1,enhanced-flv-multitrack \
            --docdir=/usr/share/doc/ffmpeg-9.0.1 &&

make &&

gcc tools/qt-faststart.c -o tools/qt-faststart
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: PDF and Postscript documentation, needs texlive ---
# --- block 3: skipped: API documentation, needs Doxygen ---
# --- block 4 ---
make install &&

install -v -m755    tools/qt-faststart /usr/bin &&
install -v -m755 -d           /usr/share/doc/ffmpeg-9.0.1 &&
install -v -m644    doc/*.txt /usr/share/doc/ffmpeg-9.0.1
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5: skipped: installs the documentation of block 2, which is not made ---
# --- block 6: skipped: installs the documentation of block 3, which is not made ---
# --- block 7: skipped: the test suite FATE, which is not run ---
# --- block 8: skipped: the test suite FATE, which is not run ---
# --- block 9: skipped: the test suite FATE, which is not run ---
