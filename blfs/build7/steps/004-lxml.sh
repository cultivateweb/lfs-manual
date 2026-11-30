# BLFS 13.1-systemd, Chapter 13. Programming: lxml-6.1.1 (page "lxml")
# main: https://files.pythonhosted.org/packages/source/l/lxml/lxml-6.1.1.tar.gz  md5 6bbd3674ecba1340b08c9180afef1829
# lxml Dependencies: libxslt-1.1.45
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user lxml
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
