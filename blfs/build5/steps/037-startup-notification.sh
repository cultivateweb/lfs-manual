# BLFS 13.1-systemd, Chapter 25. Graphical Environment Libraries: startup-notification-0.12 (page "startup-notification")
# main: https://www.freedesktop.org/software/startup-notification/releases/startup-notification-0.12.tar.gz  md5 2cd77326d4dcaed9a5a23a1232fb38e9
# Required: Xorg Libraries and xcb-util-0.4.1
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&
install -v -m644 -D doc/startup-notification.txt \
    /usr/share/doc/startup-notification-0.12/startup-notification.txt
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
