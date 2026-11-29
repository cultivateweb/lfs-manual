# BLFS 13.1-systemd, Chapter 17. Networking Libraries: nghttp2-1.70.0 (page "nghttp2")
# main: https://github.com/nghttp2/nghttp2/releases/download/v1.70.0/nghttp2-1.70.0.tar.xz  md5 3df2b4b51caa13b76032bfd2d11d4ab2
# Recommended: libxml2-2.15.3
# Optional: The following are only used if building the full package instead of only the main libraries: c-ares-1.34.8 , jansson-2.15.1 , libevent-2.1.13 , sphinx-9.1.0 , jemalloc , libev , mruby , and Spdylay .
# --- block 0 ---
./configure --prefix=/usr     \
            --disable-static  \
            --enable-lib-only \
            --docdir=/usr/share/doc/nghttp2-1.70.0 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
