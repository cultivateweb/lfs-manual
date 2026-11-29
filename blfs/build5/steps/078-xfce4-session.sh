# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: xfce4-session-4.20.4 (page "xfce4-session")
# main: https://archive.xfce.org/src/xfce/xfce4-session/4.20/xfce4-session-4.20.4.tar.bz2  md5 048a3f838449dd75d358779b528b0a63
# Required: libwnck-43.3 , libxfce4windowing-4.20.7 , and libxfce4ui-4.20.2 | Required Runtime: Xfdesktop-4.20.2
# Recommended: desktop-file-utils-0.28 , xfce4-screensaver or XScreenSaver-6.15 , shared-mime-info-2.5.1 and polkit-gnome-0.105
# --- block 0 ---
./configure --prefix=/usr       \
            --sysconfdir=/etc   \
            --disable-legacy-sm &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
update-desktop-database &&
update-mime-database /usr/share/mime
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: starting Xfce: done by user lfs, not by the build; the test types these commands on the screen (scripts/lfs-boot-test.py --xfce) ---
# --- block 4: skipped: optional: keeping the messages of the session in a file ---
