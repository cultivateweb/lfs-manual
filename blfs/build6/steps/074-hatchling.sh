# BLFS 13.1-systemd, Chapter 13. Programming: Hatchling-1.32.0 (page "hatchling")
# main: https://files.pythonhosted.org/packages/source/h/hatchling/hatchling-1.32.0.tar.gz  md5 e5870c28ce4403c12b3d9a4a4f8866fe
# Hatchling Dependencies: pathspec-1.1.1 , pluggy-1.6.0 , tomlkit-0.15.1 , and trove-classifiers-2026.6.1.19
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user hatchling
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
