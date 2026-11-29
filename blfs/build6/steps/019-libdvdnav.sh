# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libdvdnav-7.0.0 (page "libdvdnav")
# main: https://get.videolan.org/libdvdnav/7.0.0/libdvdnav-7.0.0.tar.xz  md5 e9e9f137cdd52828abc0c61b727ea579
# Required: libdvdread-7.1.1
# --- block 0 ---
sed -i "/get_option/s/libdvdnav/&-7.0.0/" meson.build
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            --default-library=shared .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
