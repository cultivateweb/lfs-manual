# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: Poppler-26.08.0 (page "poppler")
# main: https://poppler.freedesktop.org/poppler-26.08.0.tar.xz  md5 0c7953c55c449f20d97adbe355bcf49d
# extra: https://poppler.freedesktop.org/poppler-data-0.4.12.tar.gz  md5 67ee4a40aa830b1f6e2560ce5f6471ba
# Required: CMake-4.4.2 , Fontconfig-2.18.3 , and GLib-2.88.3 (with GObject Introspection)
# Recommended: Boost-1.92.0 , Cairo-1.18.4 , gpgmepp-2.1.0 , Little CMS-2.19.1 , libjpeg-turbo-3.2.0 , libpng-1.6.58 , tiff-4.7.2 , nss-3.126 , OpenJPEG-2.5.4 , and Qt-6.11.2 (required for PDF support in okular-26.04.3 )
# Optional: cURL-8.21.0 , gdk-pixbuf-2.44.7 , git-2.55.0 (for downloading test files), GTK-Doc-1.36.1 and GTK-3.24.52
# --- block 0 (changed: adds -D ENABLE_QT6=OFF; the book: "Use this parameter if Qt-6.11.2 is not installed") ---
mkdir build                         &&
cd    build                         &&

cmake -D CMAKE_BUILD_TYPE=Release   \
      -D CMAKE_INSTALL_PREFIX=/usr  \
      -D TESTDATADIR=$PWD/testfiles \
      -D ENABLE_QT5=OFF             \
      -D ENABLE_QT6=OFF             \
      -D ENABLE_UNSTABLE_API_ABI_HEADERS=ON \
      -G Ninja ..                   &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: documentation, optional ---
# --- block 3: skipped: the encoding data, optional: "If you downloaded the additional encoding data package" ---
# --- block 4: skipped: installs the encoding data of block 3, which is not unpacked ---
