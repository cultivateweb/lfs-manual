# BLFS 13.1-systemd, Chapter 4. Security: Polkit-127 (page "polkit")
# main: https://github.com/polkit-org/polkit/archive/127/polkit-127.tar.gz  md5 2cc95f1b02fc1de6c9e52db986642ec4
# Required: duktape-2.7.0 and GLib-2.88.3 (GObject Introspection recommended) | Required Runtime Dependencies: Systemd-261.2
# Recommended: libxslt-1.1.45 , and Linux-PAM-1.7.2
# Optional: GTK-Doc-1.36.1 and dbusmock-0.38.1 (required for tests) | Optional Runtime Dependencies: One polkit authentication agent for using polkit in the graphical environment: polkit-kde-agent in Plasma-6.7.4 for KDE, the agent built in gnome-shell-50.4 for GNOME, polkit-gnome-0.105 for XFCE, and 
# --- block 0 ---
groupadd -fg 27 polkitd &&
useradd -c "PolicyKit Daemon Owner" -d /etc/polkit-1 -u 27 \
        -g polkitd -s /bin/false polkitd
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup ..                   \
      --prefix=/usr              \
      --buildtype=release        \
      -D man=true                \
      -D session_tracking=logind \
      -D tests=true
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
