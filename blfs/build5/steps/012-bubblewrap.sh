# BLFS 13.1-systemd, Chapter 12. System Utilities: Bubblewrap-0.11.2 (page "bubblewrap")
# main: https://github.com/containers/bubblewrap/releases/download/v0.11.2/bubblewrap-0.11.2.tar.xz  md5 6376255e2e505100e01b20c2dafa7faf
# Optional: libxslt-1.1.45 (to generate manual pages), libseccomp-2.6.1 (built with python bindings, for tests), bash-completion , and SELinux
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: only for the test suite, which is not run ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
