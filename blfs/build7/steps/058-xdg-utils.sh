# BLFS 13.1-systemd, Chapter 41. Other X-based Programs: xdg-utils-1.2.1 (page "xdg-utils")
# main: https://gitlab.freedesktop.org/xdg/xdg-utils/-/archive/v1.2.1/xdg-utils-v1.2.1.tar.gz  md5 4c72585a98ba8f775cb9e72b066cc0df
# Required: xmlto-0.0.29 with one of Lynx-2.9.3 , Links-2.30 , or W3m | Required (runtime): Xorg Applications
# Optional (runtime): dbus-1.16.2
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
