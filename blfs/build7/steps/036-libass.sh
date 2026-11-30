# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libass-0.17.5 (page "libass")
# main: https://github.com/libass/libass/releases/download/0.17.5/libass-0.17.5.tar.xz  md5 d9aeb9dac0ca97acbaae96c35af4013b
# Required: FreeType-2.14.3 and FriBidi-1.0.16
# Recommended: Fontconfig-2.18.3 and NASM-3.02
# Optional: harfBuzz-14.3.1 and libunibreak
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
