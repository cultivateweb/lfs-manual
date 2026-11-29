# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: v4l-utils-1.32.0 (page "v4l-utils")
# main: https://www.linuxtv.org/downloads/v4l-utils/v4l-utils-1.32.0.tar.xz  md5 c484b0320a757bd08a785cad7b32147a
# Recommended: alsa-lib-1.2.16.1 , GLU-9.0.3 , and libjpeg-turbo-3.2.0
# Optional: Doxygen-1.18.0 , Qt-6.11.2 (for qv4l2 and qvidcap), sdl2-compat-2.32.70 , both LLVM-22.1.8 (with Clang and target BPF) and libbpf (for infrared remote control decoders based on BPF), and SDL_image
# --- block 0: skipped: only if both LLVM and libbpf are installed; libbpf is not ("not in BLFS") ---
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release \
      -D gconv=disabled   \
      -D doxygen-doc=disabled &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: optional contrib programs ("If you also wish") ---
