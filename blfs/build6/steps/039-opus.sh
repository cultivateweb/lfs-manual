# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: Opus-1.6.1 (page "opus")
# main: https://downloads.xiph.org/releases/opus/opus-1.6.1.tar.gz  md5 67cafc438c430aa74eeb605eef670886
# Optional: Doxygen-1.18.0 and texlive-20260301 (or install-tl-unx )
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr        \
            --buildtype=release  \
            -D docdir=/usr/share/doc/opus-1.6.1 &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
