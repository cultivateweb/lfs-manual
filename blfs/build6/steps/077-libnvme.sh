# BLFS 13.1-systemd, Chapter 9. General Libraries: libnvme-1.16.2 (page "libnvme")
# main: https://github.com/linux-nvme/libnvme/archive/v1.16.2/libnvme-1.16.2.tar.gz  md5 a6554fb50022d762021fc1e949e01520
# Optional: json-c-0.19 , keyutils-1.6.3 , and SWIG-4.5.0 (to generate the Python bindings)
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release -D libdbus=auto .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
