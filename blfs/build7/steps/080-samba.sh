# BLFS 13.1-systemd, Chapter 15. Networking Programs: Samba-4.24.6 (page "samba")
# main: https://download.samba.org/pub/samba/stable/samba-4.24.6.tar.gz  md5 7b5ede4bc9fe86378e7fb6975f1f1469
# Required: GnuTLS-3.8.13 , libtirpc-1.3.7 , Parse-Yapp-1.21 , and rpcsvc-proto-1.4.4
# Recommended: Fuse-3.18.2 , gpgme-2.1.2 , ICU-78.3 , jansson-2.15.1 , libtasn1-4.21.0 , libxslt-1.1.45 (for documentation), Linux-PAM-1.7.2 , lmdb-1.0.1 , MIT Kerberos V5-1.22.2 , and OpenLDAP-2.7.0
# Optional: Avahi-0.9-rc5 , BIND-9.20.27 , Cups-2.4.19 , Cyrus SASL-2.1.28 , GDB-17.2 , git-2.55.0 , GnuPG-2.5.21 (required for ADS and the test suite), libaio-0.3.113 , libarchive-3.8.9 (for tar in smbclient), libcap-2.78 with PAM , libgcrypt-1.12.2 , libnsl-2.0.1 , libunwind-1.8.3 , Markdown-3.10.2 
# --- block 0 ---
python3 -m venv --system-site-packages pyvenv         &&
./pyvenv/bin/pip3 install cryptography pyasn1 iso8601
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
PYTHON=$PWD/pyvenv/bin/python3             \
./configure                                \
    --prefix=/usr                          \
    --sysconfdir=/etc                      \
    --localstatedir=/var                   \
    --with-piddir=/run/samba               \
    --with-pammodulesdir=/usr/lib/security \
    --enable-fhs                           \
    --without-ad-dc                        \
    --with-system-mitkrb5                  \
    --with-systemd                         \
    --enable-selftest                      \
    --disable-rpath-install                \
    --systemd-install-services             &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
sed '1s@^.*$@#!/usr/bin/python3@' \
    -i ./bin/default/source4/scripting/bin/*.inst
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: only "If upgrading from an old version of samba"; it was not installed before ---
# --- block 4 ---
make install &&

install -v -m644 examples/smb.conf.default /etc/samba &&

sed -e "s;log file =.*;log file = /var/log/samba/%m.log;"   \
    -e "s;path = /usr/spool/samba;path = /var/spool/samba;" \
    -i /etc/samba/smb.conf.default &&

mkdir -pv /etc/openldap/schema &&

install -v -m644    examples/LDAP/README \
                    /etc/openldap/schema/README.samba &&

install -v -m644    examples/LDAP/samba* \
                    /etc/openldap/schema &&

install -v -m755    examples/LDAP/{get*,ol*} \
                    /etc/openldap/schema
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5: skipped: only to print to a printer attached to an SMB client; there is none ---
# --- block 6: skipped: the contents of /etc/samba/smb.conf, not a command; the Samba server is not used ---
# --- block 7: skipped: the contents of /etc/samba/smb.conf, not a command; the Samba server is not used ---
# --- block 8: skipped: more settings of /etc/samba/smb.conf, not a command ---
# --- block 9: skipped: the Samba server at boot: it is not used; GNOME needs the libraries ---
# --- block 10: skipped: the winbindd daemon at boot: it is not used ---
