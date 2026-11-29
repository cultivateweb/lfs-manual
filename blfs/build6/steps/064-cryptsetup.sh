# BLFS 13.1-systemd, Chapter 4. Security: cryptsetup-2.8.7 (page "cryptsetup")
# main: https://www.kernel.org/pub/linux/utils/cryptsetup/v2.8/cryptsetup-2.8.7.tar.xz  md5 a9a19068e4db32f77c0ab95c378ab290
# Required: json-c-0.19 , LVM2-2.03.42 , and popt-1.19
# Optional: asciidoctor-2.0.26 , libpwquality-1.4.5 , argon2 , libssh , mbedtls , and passwdqc
# --- block 0 ---
./configure --prefix=/usr       \
            --disable-ssh-token \
            --disable-asciidoc  &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
