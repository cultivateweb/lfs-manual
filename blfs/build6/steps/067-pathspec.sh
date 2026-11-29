# BLFS 13.1-systemd, Chapter 13. Programming: Pathspec-1.1.1 (page "pathspec")
# main: https://files.pythonhosted.org/packages/source/p/pathspec/pathspec-1.1.1.tar.gz  md5 c762d0a00d6cfc9de003e02d5072b26a
# Pathspec Dependencies: pytest-9.1.1
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user pathspec
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
