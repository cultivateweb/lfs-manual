# BLFS 13.1-systemd, Chapter 4. Security: MIT Kerberos V5-1.22.2 (page "mitkrb")
# main: https://kerberos.org/dist/krb5/1.22/krb5-1.22.2.tar.gz  md5 42472b11771d074329e0cc776d2eb5fd
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/mitkrb-1.22.2-upstream_fix-1.patch
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/mitkrb-1.22.2-security_fix-1.patch
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/mitkrb-1.22.2-openssl_4_fixes-1.patch
# Optional: BIND Utilities-9.20.27 , CrackLib-2.10.3 ( /usr/share/dict/words referred by some tests), keyutils-1.6.3 , OpenLDAP-2.7.0 , Valgrind-3.27.1 (used during the test suite), yasm-1.3.0 , libedit , cmocka , kdcproxy , pyrad , and resolv_wrapper
# --- block 0 ---
patch -Np1 -i ../mitkrb-1.22.2-upstream_fix-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
patch -Np1 -i ../mitkrb-1.22.2-security_fix-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
patch -Np1 -i ../mitkrb-1.22.2-openssl_4_fixes-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
cd src &&
sed -i -e '/eq 0/{N;s/12 //}' plugins/kdb/db2/libdb2/test/run.test &&

./configure --prefix=/usr            \
            --sysconfdir=/etc        \
            --localstatedir=/var/lib \
            --runstatedir=/run       \
            --with-system-et         \
            --with-system-ss         \
            --with-system-verto=no   \
            --enable-dns-for-realm   \
            --disable-rpath          &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
make install &&
cp -vfr ../doc -T /usr/share/doc/krb5-1.22.2
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5: skipped: a Kerberos server (KDC) of one's own and tests of it by hand; GNOME needs the library only ---
# --- block 6: skipped: a Kerberos server (KDC) of one's own and tests of it by hand; GNOME needs the library only ---
# --- block 7: skipped: a Kerberos server (KDC) of one's own and tests of it by hand; GNOME needs the library only ---
# --- block 8: skipped: a Kerberos server (KDC) of one's own and tests of it by hand; GNOME needs the library only ---
# --- block 9: skipped: a Kerberos server (KDC) of one's own and tests of it by hand; GNOME needs the library only ---
# --- block 10: skipped: a Kerberos server (KDC) of one's own and tests of it by hand; GNOME needs the library only ---
# --- block 11: skipped: a Kerberos server (KDC) of one's own and tests of it by hand; GNOME needs the library only ---
# --- block 12: skipped: a Kerberos server (KDC) of one's own and tests of it by hand; GNOME needs the library only ---
# --- block 13: skipped: a Kerberos server (KDC) of one's own and tests of it by hand; GNOME needs the library only ---
# --- block 14: skipped: a Kerberos server (KDC) of one's own and tests of it by hand; GNOME needs the library only ---
# --- block 15: skipped: a Kerberos server (KDC) of one's own and tests of it by hand; GNOME needs the library only ---
