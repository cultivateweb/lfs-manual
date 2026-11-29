# BLFS 13.1-systemd, Chapter 12. System Utilities: UDisks-2.11.2 (page "udisks2")
# main: https://github.com/storaged-project/udisks/releases/download/udisks-2.11.2/udisks-2.11.2.tar.bz2  md5 9e8e8c7f43257bc501b4896f43db9eb8
# Required: libblockdev-3.5.0 , libgudev-238 , and Polkit-127
# Recommended: Systemd-261.2 (runtime)
# Optional (Required if building GNOME): GLib-2.88.3 (with GObject Introspection) | Optional: D-Bus Python-1.4.0 (for the integration tests), GTK-Doc-1.36.1 , libxslt-1.1.45 (for the man pages), LVM2-2.03.42 , PyGObject-3.56.3 (for the integration tests), exFAT , and libiscsi | Optional Runtime Depend
# --- block 0 ---
./configure --prefix=/usr        \
            --sysconfdir=/etc    \
            --localstatedir=/var \
            --disable-static     \
            --enable-available-modules &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
