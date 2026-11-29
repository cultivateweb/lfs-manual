# BLFS 13.1-systemd, Chapter 13. Programming: Tomlkit-0.15.1 (page "tomlkit")
# main: https://files.pythonhosted.org/packages/source/t/tomlkit/tomlkit-0.15.1.tar.gz  md5 8e5245fd4099c9a6f99774b24a4591ae
# Tomlkit Dependencies: poetry-core-2.4.1
# Tomlkit Dependencies: pytest-9.1.1 and pytest-cov
# --- block 0 ---
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
pip3 install --no-index --find-links dist --no-user tomlkit
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the test suite, which is not run ---
