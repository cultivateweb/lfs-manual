# BLFS 13.1-systemd, Chapter 13. Programming: vcs_versioning-2.2.4 (page "vcs_versioning")
# main: https://files.pythonhosted.org/packages/source/v/vcs_versioning/vcs_versioning-2.2.4.tar.gz  md5 4379f311792d41c845f9b86975b1be18
# vcs_versioning Dependencies: pytest-9.1.1 and pytest-timeout
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user vcs_versioning
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the test suite, which is not run ---
