# BLFS 13.1-systemd, Chapter 17. Networking Libraries: cURL-8.21.0 (page "curl")
# main: https://curl.se/download/curl-8.21.0.tar.xz  md5 230131079987135cbe1eadb77a04af57
# Recommended: libpsl-0.23.3 and nghttp2-1.70.0 (required to use the system cURL in Rustc ) | Recommended at runtime: make-ca-1.16.1
# Optional: Brotli-1.2.0 , c-ares-1.34.8 , GnuTLS-3.8.13 , libidn2-2.3.8 , libssh2-1.11.1 , MIT Kerberos V5-1.22.2 , OpenLDAP-2.7.0 , Samba-4.24.6 (runtime, for NTLM authentication), gsasl , impacket , libmetalink , librtmp , ngtcp2 , quiche , and SPNEGO | Optional if Running the Test Suite: Apache-2.
# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --with-openssl   \
            --with-ca-path=/etc/ssl/certs &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&

rm -rf docs/examples/.deps &&

find docs \( -name Makefile\* -o  \
             -name \*.1       -o  \
             -name \*.3       -o  \
             -name CMakeLists.txt \) -delete &&

cp -v -R docs -T /usr/share/doc/curl-8.21.0
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
