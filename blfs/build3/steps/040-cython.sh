# BLFS 13.1-systemd, Chapter 13. Programming: Cython-3.2.9 (page "cython")
# main: https://github.com/cython/cython/releases/download/3.2.9/cython-3.2.9.tar.gz  md5 775ad752cdb021193f3ef323228388d5
# Optional (for tests): GDB-17.2 and pytest-9.1.1
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user Cython
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
