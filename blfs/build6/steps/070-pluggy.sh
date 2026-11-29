# BLFS 13.1-systemd, Chapter 13. Programming: Pluggy-1.6.0 (page "pluggy")
# main: https://files.pythonhosted.org/packages/source/p/pluggy/pluggy-1.6.0.tar.gz  md5 54391218af778acb006c2d915085d469
# Pluggy Dependencies: setuptools_scm-10.1.2
# Pluggy Dependencies: pytest-9.1.1
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user pluggy
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
