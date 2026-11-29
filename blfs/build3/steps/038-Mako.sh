# BLFS 13.1-systemd, Chapter 13. Programming: Mako-1.4.1 (page "Mako")
# main: https://files.pythonhosted.org/packages/source/M/Mako/mako-1.4.1.tar.gz  md5 9c09a897c23a34df7ba614ec2d7229e1
# Mako Dependencies: pytest-9.1.1
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user Mako
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
