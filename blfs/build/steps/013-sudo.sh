# BLFS 13.1-systemd, Chapter 4. Security: Sudo-1.9.17p2 (page "sudo")
# main: https://www.sudo.ws/dist/sudo-1.9.17p2.tar.gz  md5 dcbf46f739ae06b076e1a11cbb271a10
# Optional: Linux-PAM-1.7.2 , MIT Kerberos V5-1.22.2 , OpenLDAP-2.7.0 , MTA (that provides a sendmail command), AFS , libaudit , Opie , and Sssd
# --- block 0 ---
sed -e 's/\([->.a-zA-Z_]*\)->length/ASN1_STRING_length(\1)/' \
    -i lib/iolog/hostcheck.c
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
./configure --prefix=/usr         \
            --libexecdir=/usr/lib \
            --with-secure-path    \
            --with-env-editor     \
            --docdir=/usr/share/doc/sudo-1.9.17p2 \
            --with-passprompt="[sudo] password for %p: " &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
cat > /etc/sudoers.d/00-sudo << "EOF"
Defaults secure_path="/usr/sbin:/usr/bin"
%wheel ALL=(ALL) ALL
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: for Linux-PAM only; it is not installed ---
