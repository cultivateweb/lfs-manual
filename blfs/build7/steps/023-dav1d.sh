# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: dav1d-1.5.4 (page "dav1d")
# main: https://code.videolan.org/videolan/dav1d/-/archive/1.5.4/dav1d-1.5.4.tar.gz  md5 af9b8fdb97f436a76b73425ed16b6239
# Recommended: NASM-3.02
# Optional: xxhash
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release --wrap-mode=nofallback .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
