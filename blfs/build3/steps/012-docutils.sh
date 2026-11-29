# BLFS 13.1-systemd, Chapter 13. Programming: docutils-0.23 (page "docutils")
# main: https://files.pythonhosted.org/packages/source/d/docutils/docutils-0.23.tar.gz  md5 39d10acfd1fc81b87f5de84418b88be9
# --- block 0: skipped: removes files of a previous version; docutils was not installed before ---
# --- block 1 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
pip3 install --no-index --find-links dist --no-user docutils
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
