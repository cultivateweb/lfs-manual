# BLFS 13.1-systemd, Chapter 13. Programming: PyYAML-6.0.3 (page "PyYAML")
# main: https://files.pythonhosted.org/packages/source/P/PyYAML/pyyaml-6.0.3.tar.gz  md5 dbc6f815cd75160ccf12e470be1c8d6e
# PyYAML Dependencies: cython-3.2.9 and libyaml-0.2.5
# PyYAML Dependencies: pytest-9.1.1 (for testing)
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user PyYAML
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
