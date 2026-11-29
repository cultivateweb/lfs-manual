# BLFS 13.1-systemd, Chapter 24. Graphical Environments: Xorg-Server-21.1.24 (page "xorg-server")
# main: https://www.x.org/pub/individual/xserver/xorg-server-21.1.24.tar.xz  md5 19c2d104a6c9ba85b4896ef75b2d1084
# Required: libxcvt-0.1.3 , Pixman-0.46.4 , Xorg Fonts (only font-util), and at runtime: xkeyboard-config-2.48
# Recommended: libepoxy-1.5.10 (needed for glamor), libtirpc-1.3.7 , Systemd-261.2 (runtime), and xorg-libinput-1.5.0 (runtime)
# Optional: acpid-2.0.34 (runtime), Doxygen-1.18.0 (to build API documentation), fop-2.11 (to build documentation), libunwind-1.8.3 , Nettle-4.0 , libgcrypt-1.12.2 , XCB Utilities (to build Xephyr), xmlto-0.0.29 (to build documentation), xkeyboard-config-2.48 (for tests), rendercheck (for tests), and 
# --- block 0: skipped: the TearFree patch, only to work around a tearing picture ---
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup ..              \
      --prefix=$XORG_PREFIX \
      --localstatedir=/var  \
      -D glamor=true        \
      -D xkb_output_dir=/var/lib/xkb &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install &&
mkdir -pv /etc/X11/xorg.conf.d
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
