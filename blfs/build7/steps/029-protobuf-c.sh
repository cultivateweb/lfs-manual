# BLFS 13.1-systemd, Chapter 9. General Libraries: Protobuf-c-1.5.2 (page "protobuf-c")
# main: https://github.com/protobuf-c/protobuf-c/releases/download/v1.5.2/protobuf-c-1.5.2.tar.gz  md5 0612ee47cccaaf4ad1c4f0c8bdc13abf
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/protobuf-c-1.5.2-protobuf34_fix-1.patch
# Required: Protobuf-35.1
# Optional: Doxygen-1.18.0
# --- block 0 ---
patch -Np1 -i ../protobuf-c-1.5.2-protobuf34_fix-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
CXXFLAGS="${CXXFLAGS:--O2 -g} -std=c++20" \
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
