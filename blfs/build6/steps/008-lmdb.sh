# BLFS 13.1-systemd, Chapter 22. Databases: lmdb-1.0.1 (page "lmdb")
# main: https://git.openldap.org/openldap/openldap/-/archive/LMDB_1.0.1/openldap-LMDB_1.0.1.tar.bz2  md5 f060b9e036cd5d998b7b3ca1498d7715
# --- block 0 ---
cd libraries/liblmdb &&
make                 &&
sed -i 's| liblmdb.a||' Makefile
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make prefix=/usr install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
