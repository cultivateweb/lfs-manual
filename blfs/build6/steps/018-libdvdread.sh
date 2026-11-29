# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: libdvdread-7.1.1 (page "libdvdread")
# main: https://get.videolan.org/libdvdread/7.1.1/libdvdread-7.1.1.tar.xz  md5 bfd662e9180dabad03bae95292b38a50
# --- block 0 ---
sed -i "/get_option/s/libdvdread/&-7.1.1/" meson.build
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
