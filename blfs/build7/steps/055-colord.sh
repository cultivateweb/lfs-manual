# BLFS 13.1-systemd, Chapter 12. System Utilities: Colord-1.4.8 (page "colord")
# main: https://www.freedesktop.org/software/colord/releases/colord-1.4.8.tar.xz  md5 4d17dea7fe5460c2ea16aee64dca2ecb
# Required: dbus-1.16.2 , GLib-2.88.3 (GObject Introspection recommended), Little CMS-2.19.1 , libgudev-238 , libgusb-0.4.9 , and Polkit-127
# Recommended: Systemd-261.2 (runtime) and Vala-0.56.19
# Optional: gnome-desktop-44.5 and colord-gtk-0.3.1 (to build the example tools), docbook-xml-5.0 , docbook-xsl-ns-1.79.2 , and libxslt-1.1.45 (to build the man pages), GTK-Doc-1.36.1 , SANE-1.4.0 , ArgyllCMS , and Bash Completion
# --- block 0 ---
groupadd -g 71 colord &&
useradd -c "Color Daemon Owner" -d /var/lib/colord -u 71 \
        -g colord -s /bin/false colord
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup ..                  \
      --prefix=/usr             \
      --buildtype=release       \
      -D daemon_user=colord     \
      -D vapi=true              \
      -D systemd=true           \
      -D libcolordcompat=true   \
      -D argyllcms_sensor=false \
      -D bash_completion=false  \
      -D docs=false             \
      -D man=false              &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: man pages, need docbook-xml-5.0, which is not installed ---
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
