# BLFS 13.1-systemd, Chapter 17. Networking Libraries: libsoup-3.6.6 (page "libsoup3")
# main: https://download.gnome.org/sources/libsoup/3.6/libsoup-3.6.6.tar.xz  md5 9e07742595800ecf301eafb52300dd89
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/libsoup-3.6.6-upstream_fixes-1.patch
# Required: glib-networking-2.80.1 , libpsl-0.23.3 , libxml2-2.15.3 , and nghttp2-1.70.0
# Recommended: GLib-2.88.3 (with GObject Introspection) and Vala-0.56.19
# Optional: Apache-2.4.68 (required to run the test suite), Brotli-1.2.0 , cURL-8.21.0 (required to run the test suite), Gi-DocGen-2026.1 , MIT Kerberos V5-1.22.2 (required to run the test suite), PHP-8.5.9 compiled with XMLRPC-EPI support (only used for the XMLRPC regression tests), Samba-4.24.6 (ntl
# --- block 0 ---
patch -Np1 -i ../libsoup-3.6.6-upstream_fixes-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
sed 's/apiversion/soup_version/' -i docs/reference/meson.build
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr          \
            --buildtype=release    \
            --wrap-mode=nofallback \
            ..                     &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
