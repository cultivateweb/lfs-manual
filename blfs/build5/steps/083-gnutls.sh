# BLFS 13.1-systemd, Chapter 4. Security: GnuTLS-3.8.13 (page "gnutls")
# main: https://www.gnupg.org/ftp/gcrypt/gnutls/v3.8/gnutls-3.8.13.tar.xz  md5 a97671c1839340c6b43c23ccb3237180
# Required: Nettle-4.0
# Recommended: make-ca-1.16.1 , libunistring-1.4.2 , libtasn1-4.21.0 , and p11-kit-0.26.5
# Optional: Brotli-1.2.0 , Doxygen-1.18.0 , GTK-Doc-1.36.1 , libidn-1.44 or libidn2-2.3.8 , libseccomp-2.6.1 , Net-tools-2.10 (used during the test suite), texlive-20260301 or install-tl-unx , Valgrind-3.27.1 (used during the test suite), autogen , cmocka and (used during the test suite if the DANE li
# --- block 0 ---
./configure --prefix=/usr \
            --docdir=/usr/share/doc/gnutls-3.8.13 \
            --with-default-trust-store-pkcs11="pkcs11:" &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
