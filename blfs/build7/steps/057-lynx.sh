# BLFS 13.1-systemd, Chapter 18. Text Web Browsers: Lynx-2.9.3 (page "lynx")
# main: https://invisible-mirror.net/archives/lynx/tarballs/lynx2.9.3.tar.bz2  md5 faedd64b8e3cb87ae41197340cc3016a
# Recommended: Brotli-1.2.0
# Optional: GnuTLS-3.8.13 (experimental, to replace openssl), libarchive-3.8.9 , libidn2-2.3.8 , Zip-3.0 , an MTA (that provides a sendmail command), and Sharutils-4.15.2 (for the uudecode program)
# --- block 0 ---
./configure --prefix=/usr           \
            --sysconfdir=/etc/lynx  \
            --with-zlib             \
            --with-bzlib            \
            --with-ssl              \
            --with-screen=ncursesw  \
            --enable-ipv6           \
            --enable-locale-charset \
            --enable-nls            \
            --datadir=/usr/share/doc/lynx-2.9.3 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install-full
chgrp -v -R root /usr/share/doc/lynx-2.9.3/lynx_doc
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
sed -e '/#LOCALE/     a LOCALE_CHARSET:TRUE'     \
    -i /etc/lynx/lynx.cfg
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
sed -e '/#DEFAULT_ED/ a DEFAULT_EDITOR:vi'       \
    -i /etc/lynx/lynx.cfg
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
sed -e '/#PERSIST/    a PERSISTENT_COOKIES:TRUE' \
    -i /etc/lynx/lynx.cfg
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
