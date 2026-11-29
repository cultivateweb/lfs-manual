# BLFS 13.1-systemd, Chapter 5. File Systems and Disk Management: Fuse-3.18.2 (page "fuse3")
# main: https://github.com/libfuse/libfuse/releases/download/fuse-3.18.2/fuse-3.18.2.tar.gz  md5 43c6f6cd2c1368d916f6fb080eb39cbb
# Optional: Doxygen-1.18.0 (to rebuild the API documentation), pytest-9.1.1 (required for tests), Which-2.25 (required for tests), and looseversion (for tests)
# --- block 0 ---
sed -i '/^udev/,$ s/^/#/' util/meson.build &&

mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: rebuilds the API documentation, needs Doxygen; the package includes it ---
# --- block 2: skipped: the test suite, which is not run ---
# --- block 3 ---
ninja install                  &&
chmod u+s /usr/bin/fusermount3 &&

cd ..                          &&
cp -Rv doc/html -T /usr/share/doc/fuse-3.18.2  &&
install -v -m644   doc/{README.NFS,kernel.txt} \
                   /usr/share/doc/fuse-3.18.2
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
cat > /etc/fuse.conf << "EOF"
# Set the maximum number of FUSE mounts allowed to non-root users.
# The default is 1000.
#
#mount_max = 1000

# Allow non-root users to specify the 'allow_other' or 'allow_root'
# mount options.
#
#user_allow_other
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
