# BLFS 13.1-systemd, Chapter 5. File Systems and Disk Management: LVM2-2.03.42 (page "lvm2")
# main: https://sourceware.org/ftp/lvm2/LVM2.2.03.42.tgz  md5 1cfc17fcbdc5103492b4504c5ddaa274
# Required: libaio-0.3.113
# Optional for tests: btrfs-progs-7.1 , dosfstools-4.2 , jfsutils-1.1.15 , mdadm-4.6 , parted-3.7 , Valgrind-3.27.1 , Which-2.25 , xfsprogs-7.1.1 , reiserfsprogs , thin-provisioning-tools , and vdo
# --- block 0 ---
PATH+=:/usr/sbin                \
./configure --prefix=/usr       \
            --enable-cmdlib     \
            --enable-pkgconfig  \
            --enable-udev_sync  &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: installs a minimal set of tools for the test suite, which is not run ---
# --- block 2: skipped: for the test suite, which is not run ---
# --- block 3: skipped: the test suite, which is not run ---
# --- block 4: skipped: switches for the test suite, which is not run (a part of a command, not a command) ---
# --- block 5 ---
make install
make install_systemd_units
rc=$?; [ $rc -eq 0 ] || { echo "block 5 failed: exit $rc"; exit $rc; }
# --- block 6 ---
sed -e '/locking_dir =/{s/#//;s/var/run/}' \
    -i /etc/lvm/lvm.conf
rc=$?; [ $rc -eq 0 ] || { echo "block 6 failed: exit $rc"; exit $rc; }
