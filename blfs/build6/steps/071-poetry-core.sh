# BLFS 13.1-systemd, Chapter 13. Programming: Poetry-core-2.4.1 (page "poetry-core")
# main: https://files.pythonhosted.org/packages/source/p/poetry_core/poetry_core-2.4.1.tar.gz  md5 6c4fb726467b1e270892f51c54c392ba
# Poetry-core Dependencies: pytest-9.1.1 , build-1.5.1 , pytest-cov , pytest-mock , and virtualenv
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user poetry-core
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the test suite, which is not run ---
