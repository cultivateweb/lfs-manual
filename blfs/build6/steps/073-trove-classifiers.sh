# BLFS 13.1-systemd, Chapter 13. Programming: Trove-Classifiers-2026.6.1.19 (page "trove-classifiers")
# main: https://files.pythonhosted.org/packages/source/t/trove_classifiers/trove_classifiers-2026.6.1.19.tar.gz  md5 fb231b2e9492a5d34fb9bec0250f0f55
# Trove-Classifiers Dependencies: pytest-9.1.1
# --- block 0 ---
sed -i '/calver/s/^/#/;$iversion="2026.6.1.19"' setup.py
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
pip3 install --no-index --find-links dist --no-user trove-classifiers
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
