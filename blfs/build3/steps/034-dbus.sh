# BLFS 13.1-systemd, Chapter 12. System Utilities: dbus-1.16.2 (page "dbus")
# main: https://dbus.freedesktop.org/releases/dbus/dbus-1.16.2.tar.xz  md5 97832e6f0a260936d28536e5349c22e5
# Recommended: Xorg Libraries (for dbus-launch program)
# Optional: Systemd-261.2 (runtime, for registering services launched by D-Bus session daemon as systemd user services); For the tests: D-Bus Python-1.4.0 , PyGObject-3.56.3 , and Valgrind-3.27.1 ; for documentation: Doxygen-1.18.0 , xmlto-0.0.29 , Ducktype , and Yelp Tools
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr          \
            --buildtype=release    \
            --wrap-mode=nofallback \
            .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: only for a DESTDIR install ---
# --- block 3 ---
if [ -e /usr/share/doc/dbus ]; then
  rm -rf /usr/share/doc/dbus-1.16.2    &&
  mv -v  /usr/share/doc/dbus{,-1.16.2}
fi
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: the test suite, which is not run ---
# --- block 5: skipped: example: services kept outside /usr/share/dbus-1/services; there are none ---
# --- block 6: skipped: optional: starting the session bus from a startup script ---
# --- block 7: skipped: goes with block 6 ---
