# BLFS 13.1-systemd, Chapter 4. Security: Cyrus SASL-2.1.28 (page "cyrus-sasl")
# main: https://github.com/cyrusimap/cyrus-sasl/releases/download/cyrus-sasl-2.1.28/cyrus-sasl-2.1.28.tar.gz  md5 6f228a692516f5318a64505b46966cfa
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/cyrus-sasl-2.1.28-gcc15_fixes-1.patch
# Recommended: lmdb-1.0.1
# Optional: Linux-PAM-1.7.2 , MIT Kerberos V5-1.22.2 , MariaDB-12.3.3 or MySQL , OpenLDAP-2.7.0 , PostgreSQL-18.6 , sphinx-9.1.0 (needed for regenerating the documentation), Berkeley DB (deprecated), krb4 , Dmalloc , and Pod::POM::View::Restructured (needed for regenerating the documentation)
# --- block 0 ---
patch -Np1 -i ../cyrus-sasl-2.1.28-gcc15_fixes-1.patch &&
autoreconf -fiv
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
sed '/saslint/a #include <time.h>'       -i lib/saslutil.c &&
sed '/plugin_common/a #include <time.h>' -i plugins/cram.c
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
./configure --prefix=/usr                       \
            --sysconfdir=/etc                   \
            --enable-auth-sasldb                \
            --with-dblib=lmdb                   \
            --with-dbpath=/var/lib/sasl/sasldb2 \
            --with-sphinx-build=no              \
            --with-saslauthd=/var/run/saslauthd &&
make -j1
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
make install &&
install -v -dm755                          /usr/share/doc/cyrus-sasl-2.1.28/html &&
install -v -m644  saslauthd/LDAP_SASLAUTHD /usr/share/doc/cyrus-sasl-2.1.28      &&
install -v -m644  doc/legacy/*.html        /usr/share/doc/cyrus-sasl-2.1.28/html &&
install -v -dm700 /var/lib/sasl
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: the saslauthd daemon at startup: only "If you need to run the saslauthd daemon" ---
