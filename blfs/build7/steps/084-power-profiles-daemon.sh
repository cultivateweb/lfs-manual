# BLFS 13.1-systemd, Chapter 12. System Utilities: Power-profiles-daemon-0.30 (page "power-profiles-daemon")
# main: https://gitlab.freedesktop.org/upower/power-profiles-daemon/-/archive/0.30/power-profiles-daemon-0.30.tar.gz  md5 b72dbed7159cbeff972e9a20ddcc7388
# Required: Polkit-127 , PyGObject-3.56.3 (pycairo is not needed), and UPower-1.91.3
# Optional: GTK-Doc-1.36.1 , The rest are for the tests, dbusmock-0.38.1 , umockdev-0.19.8 , isort , and mccabe
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup                \
      --prefix=/usr        \
      --buildtype=release  \
      -D gtk_doc=false     \
      -D tests=false       \
      .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
systemctl enable power-profiles-daemon
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: example: listing the power profiles ---
# --- block 4: skipped: example: choosing a power profile ---
# --- block 5: skipped: example: choosing how the processor's speed is set, by hand ---
