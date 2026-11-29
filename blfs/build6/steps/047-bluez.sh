# BLFS 13.1-systemd, Chapter 12. System Utilities: BlueZ-5.87 (page "bluez")
# main: https://www.kernel.org/pub/linux/bluetooth/bluez-5.87.tar.xz  md5 6c6f8445ec3d2fa3cc570a671ccea9fa
# Required: dbus-1.16.2 , GLib-2.88.3 , and libical-4.0.5
# Recommended: docutils-0.23 (to generate man pages)
# --- block 0 ---
./configure --prefix=/usr         \
            --sysconfdir=/etc     \
            --localstatedir=/var  \
            --enable-library      &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&
ln -svf ../libexec/bluetooth/bluetoothd /usr/sbin
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
install -v -dm555 /etc/bluetooth &&
install -v -m644 src/main.conf /etc/bluetooth/main.conf
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: documentation, optional ("If desired") ---
# --- block 4: skipped: optional configuration file ("You can optionally install") ---
# --- block 5: skipped: optional configuration file ("You can optionally install") ---
# --- block 6: skipped: the Bluetooth daemon at boot: BlueZ is here a build dependency of PipeWire, and the machine has no Bluetooth (KERNEL_SKIP) ---
# --- block 7: skipped: the obexd daemon for Bluetooth programs: BlueZ is here a build dependency of PipeWire ---
