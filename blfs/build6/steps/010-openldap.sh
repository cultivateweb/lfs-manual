# BLFS 13.1-systemd, Chapter 23. Other Server Software: OpenLDAP-2.7.0 (page "openldap")
# main: https://www.openldap.org/software/download/OpenLDAP/openldap-release/openldap-2.7.0.tgz  md5 fcb40191baba83c1f237d79f85835283
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/openldap-2.7.0-consolidated-1.patch
# Recommended: Cyrus SASL-2.1.28
# Optional: GnuTLS-3.8.13 , unixODBC-2.3.14 , MariaDB-12.3.3 or PostgreSQL-18.6 or MySQL , OpenSLP , and WiredTiger
# --- block 0 ---
patch -Np1 -i ../openldap-2.7.0-consolidated-1.patch &&
autoconf &&

./configure --prefix=/usr     \
            --sysconfdir=/etc \
            --disable-static  \
            --enable-dynamic  \
            --disable-debug   \
            --disable-slapd   &&

make depend &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones" ---
# --- block 3: skipped: the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones" ---
# --- block 4: skipped: the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones" ---
# --- block 5: skipped: the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones" ---
# --- block 6: skipped: the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones" ---
# --- block 7: skipped: the LDAP server: GnuPG needs only the client part, which blocks 0 and 1 install, "instead of the following ones" ---
