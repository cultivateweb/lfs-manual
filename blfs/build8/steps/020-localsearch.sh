# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: localsearch-3.11.1 (page "localsearch")
# main: https://download.gnome.org/sources/localsearch/3.11/localsearch-3.11.1.tar.xz  md5 1406955c072af72776fdcbb9b12dc103
# Required: gexiv2-0.16.2 , gst-plugins-base-1.28.6 , and tinysparql-3.11.1
# Recommended: Exempi-2.6.6 , giflib-6.1.3 , FFmpeg-9.0.1 , ICU-78.3 , libexif-0.6.26 , libgxps-0.3.2 , libseccomp-2.6.1 , libwebp-1.6.0 , Poppler-26.08.0 , and UPower-1.91.3
# Optional: asciidoc-10.2.1 (to build manual pages; note that manual pages are required for some tests), CMake-4.4.2 , gst-plugins-good-1.28.6 (for one test), libgsf-1.14.58 , dbusmock-0.38.1 (for functional tests), totem-pl-parser-3.26.7 , libcue , libitpcdata , libosinfo , and gupnp
# --- block 0: skipped: only when upgrading from a version known as tracker-miners; it was not installed before ---
# --- block 1: skipped: a longer time limit for the tests, which are not run ---
# --- block 2 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr             \
            --buildtype=release       \
            -D man=false              \
            -D functional_tests=false \
            ..                        &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: the test suite, which is not run ---
# --- block 4 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
