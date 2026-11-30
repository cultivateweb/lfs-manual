# BLFS 13.1-systemd, Chapter 9. General Libraries: boost-1.92.0 (page "boost")
# main: https://github.com/boostorg/boost/releases/download/boost-1.92.0/boost-1.92.0-b2-nodocs.tar.xz  md5 01f7ba6534c21e1b49dc9f69524bf5e4
# Recommended: Which-2.25
# Optional: ICU-78.3 , NumPy-2.5.2 , and Open MPI
# --- block 0 ---
case $(uname -m) in
   i?86)
      sed -e "s/defined(__MINGW32__)/& || defined(__i386__)/" \
          -i ./libs/stacktrace/src/exception_headers.h ;;
esac
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
./bootstrap.sh --prefix=/usr --with-python=python3 &&
./b2 stage -j$(nproc) threading=multi link=shared
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: only when a new version is installed over a previous one; Boost was not installed before ---
# --- block 3 ---
./b2 install threading=multi link=shared
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
