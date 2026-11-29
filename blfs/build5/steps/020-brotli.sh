# BLFS 13.1-systemd, Chapter 9. General Libraries: brotli-1.2.0 (page "brotli")
# main: https://github.com/google/brotli/archive/v1.2.0/brotli-1.2.0.tar.gz  md5 8fbfae9a5ecbc278ae7f761ecb6d1285
# Required: CMake-4.4.2
# Optional: pytest-9.1.1 (for testing Python3 bindings)
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D CMAKE_BUILD_TYPE=Release  \
      -G Ninja .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the Python 3 bindings, optional ("if desired") ---
# --- block 3: skipped: installs the Python 3 bindings of block 2, which are not built ---
