# BLFS 13.1-systemd, Chapter 9. General Libraries: libusb-1.0.30 (page "libusb")
# main: https://github.com/libusb/libusb/releases/download/v1.0.30/libusb-1.0.30.tar.bz2  md5 b0b0bacc2c6919515db8e863f0517db8
# Optional: Doxygen-1.18.0 (for generating documentation) and umockdev-0.19.8 (for the test suite)
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Doxygen ---
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: installs the API documentation of block 1, which is not made ---
