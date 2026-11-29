# BLFS 13.1-systemd, Chapter 13. Programming: PyCairo-1.29.1 (page "pycairo")
# main: https://github.com/pygobject/pycairo/releases/download/v1.29.1/pycairo-1.29.1.tar.gz  md5 fc7c3b4104e88df7dea34af4314b9d12
# PyCairo Dependencies: Cairo-1.18.4
# PyCairo Dependencies: pytest-9.1.1 (for tests)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
