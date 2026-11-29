# BLFS 13.1-systemd, Chapter 12. System Utilities: Which-2.25 and Alternatives (page "which")
# main: https://ftpmirror.gnu.org/which/which-2.25.tar.gz  md5 60140cb2637634e4f4e68c2e98c6a07b
# --- block 0 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the other choice: a script instead of the package, "for those who don't want to install the package" ---
