# BLFS 13.1-systemd, Chapter 17. Networking Libraries: libpsl-0.23.3 (page "libpsl")
# main: https://github.com/rockdaboot/libpsl/releases/download/0.23.3/libpsl-0.23.3.tar.gz  md5 596df43f3c2a8f1d4a677b032ccbc820
# Recommended: libidn2-2.3.8 and libunistring-1.4.2
# Optional: GTK-Doc-1.36.1 (for documentation), ICU-78.3 (may be used instead of libidn2), libidn-1.44 (may be used instead of libidn2), Valgrind-3.27.1 (for tests)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release &&

ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
