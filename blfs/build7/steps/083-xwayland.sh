# BLFS 13.1-systemd, Chapter 24. Graphical Environments: Xwayland-24.1.13 (page "xwayland")
# main: https://www.x.org/pub/individual/xserver/xwayland-24.1.13.tar.xz  md5 f84a91c4d3aee2b18b1864fe2bbe78c3
# Required: libxcvt-0.1.3 , Pixman-0.46.4 , wayland-protocols-1.49 , Xorg Applications (runtime), and Xorg Fonts (only font-util)
# Recommended: libepoxy-1.5.10 , libtirpc-1.3.7 , and Mesa-26.1.7
# Optional: git-2.55.0 (to download packages needed for the tests), libei-1.6.0 , libgcrypt-1.12.2 , Nettle-4.0 , xmlto-0.0.29 , Xorg Legacy Fonts (only bdftopcf, for building fonts required for the tests), rendercheck (for tests), and weston (for tests)
# --- block 0 ---
sed -i '/install_man/,$d' meson.build &&

mkdir build &&
cd    build &&

meson setup ..              \
      --prefix=$XORG_PREFIX \
      --buildtype=release   \
      -D xkb_output_dir=/var/lib/xkb &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: for the test suite, which is not run ---
# --- block 2: skipped: the test suite, which is not run ---
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: only "If Xorg-Server-21.1.24 is not installed"; it is, since stage 3 ---
