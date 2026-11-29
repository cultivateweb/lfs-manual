# BLFS 13.1-systemd, Chapter 13. Programming: Setuptools_scm-10.1.2 (page "setuptools_scm")
# main: https://files.pythonhosted.org/packages/source/s/setuptools_scm/setuptools_scm-10.1.2.tar.gz  md5 fc7dfeae0b61636e3705547acc9f3276
# Setuptools_scm Dependencies: vcs_versioning-2.2.4
# Setuptools_scm Dependencies: build-1.5.1 , git-2.55.0 , mercurial-7.2.4 , pytest-9.1.1 , Sudo-1.9.17p2 , pytest-timeout , rich , ruff , mypy , griffe , and flake8
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user setuptools_scm
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the test suite, which is not run ---
