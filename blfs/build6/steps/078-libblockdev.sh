# BLFS 13.1-systemd, Chapter 9. General Libraries: libblockdev-3.5.0 (page "libblockdev")
# main: https://github.com/storaged-project/libblockdev/releases/download/3.5.0/libblockdev-3.5.0.tar.gz  md5 68448042ea0a2073098fc4ae37b01cbf
# Required: GLib-2.88.3 (GObject Introspection required for GNOME)
# Recommended: cryptsetup-2.8.7 , keyutils-1.6.3 , libatasmart-0.19 , libbytesize-2.12 , libnvme-1.16.2 , and LVM2-2.03.42
# Optional: btrfs-progs-7.1 , GTK-Doc-1.36.1 , json-glib-1.10.8 , mdadm-4.6 , parted-3.7 , smartmontools-7.5 , volume_key , ndctl , and targetcli (for tests)
# --- block 0 ---
./configure --prefix=/usr      \
            --sysconfdir=/etc  \
            --with-python3     \
            --without-escrow   \
            --without-gtk-doc  \
            --without-lvm      \
            --without-lvm_dbus \
            --without-nvdimm   \
            --without-tools    \
            --without-smartmontools &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
