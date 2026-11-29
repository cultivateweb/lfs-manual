# BLFS 13.1-systemd, Chapter 13. Programming: CMake-4.4.2 (page "cmake")
# main: https://cmake.org/files/v4.4/cmake-4.4.2.tar.gz  md5 6911f0379d901db23619413f092b99ef
# Recommended: cURL-8.21.0 , libarchive-3.8.9 , libuv-1.52.1 , and nghttp2-1.70.0
# Optional: GCC-16.2.0 (for gfortran), git-2.55.0 (for use during tests), mercurial-7.2.4 (for use during tests), OpenJDK-21.0.12.1 (for use during tests), Qt-6.11.2 (for the Qt-based GUI), sphinx-9.1.0 (for building documents), Subversion-1.14.5 (for testing), cppdap , jsoncpp , and rhash
# --- block 0 ---
sed -i '/"lib64"/s/64//' Modules/GNUInstallDirs.cmake &&

./bootstrap --prefix=/usr        \
            --system-libs        \
            --mandir=/share/man  \
            --no-system-jsoncpp  \
            --no-system-cppdap   \
            --no-system-librhash \
            --docdir=/share/doc/cmake-4.4.2 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
