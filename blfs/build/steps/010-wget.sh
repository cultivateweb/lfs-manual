# BLFS 13.1-systemd, Chapter 15. Networking Programs: Wget-1.25.0 (page "wget")
# main: https://ftpmirror.gnu.org/wget/wget-1.25.0.tar.gz  md5 c70ba58b36f944e8ba1d655ace552881
# Recommended: libpsl-0.23.3 | Recommended at runtime: make-ca-1.16.1
# Optional: GnuTLS-3.8.13 , HTTP-Daemon-6.17 (for the test suite), IO-Socket-SSL-2.099 (for the test suite), libidn2-2.3.8 , libproxy-0.5.12 , and Valgrind-3.27.1 (for the test suite)
# --- block 0 ---
NEW_LINE='#if !defined OPENSSL_NO_SSL3_METHOD '
NEW_LINE+='&& OPENSSL_VERSION_NUMBER < 0x40000000L'

sed -i "/SSL3/c $NEW_LINE" src/openssl.c

unset NEW_LINE 
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
./configure --prefix=/usr      \
            --sysconfdir=/etc  \
            --with-ssl=openssl &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
