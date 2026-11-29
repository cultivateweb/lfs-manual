# BLFS 13.1-systemd, Chapter 13. Programming: Pygments-2.20.0 (page "pygments")
# main: https://files.pythonhosted.org/packages/source/P/Pygments/pygments-2.20.0.tar.gz  md5 358297d0a1db8e4beff8eebc0620960e
# Required: hatchling-1.32.0
# Optional (for testing): pytest-9.1.1 and wcag-contrast-ratio
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user Pygments
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the test suite, which is not run ---
