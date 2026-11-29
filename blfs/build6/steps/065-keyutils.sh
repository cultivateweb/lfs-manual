# BLFS 13.1-systemd, Chapter 9. General Libraries: keyutils-1.6.3 (page "keyutils")
# main: https://git.kernel.org/pub/scm/linux/kernel/git/dhowells/keyutils.git/snapshot/keyutils-1.6.3.tar.gz  md5 6b70b2b381c1b6d9adfaf66d5d3e7c00
# Optional: lsb-tools-0.12 (referred by the test suite)
# --- block 0 ---
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make NO_ARLIB=1 LIBDIR=/usr/lib BINDIR=/usr/bin SBINDIR=/usr/sbin install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the test suite, which is not run ---
