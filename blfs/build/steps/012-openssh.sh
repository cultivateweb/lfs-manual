# BLFS 13.1-systemd, Chapter 4. Security: OpenSSH-10.5p1 (page "openssh")
# main: https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-10.5p1.tar.gz  md5 a95119f402dfa0166c9dd1237239085c
# Optional: GDB-17.2 (for tests), Linux-PAM-1.7.2 (PAM configuration files from Shadow-4.20.2 are used to create openssh ones), Xorg Applications (or Xorg build environment , see Command Explanations), MIT Kerberos V5-1.22.2 , libedit , LibreSSL Portable , OpenSC , and libsectok | Optional at runtime 
# --- block 0 ---
install -v -g sys -m700 -d /var/lib/sshd &&

groupadd -g 50 sshd        &&
useradd  -c 'sshd PrivSep' \
         -d /var/lib/sshd  \
         -g sshd           \
         -s /bin/false     \
         -u 50 sshd
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
./configure --prefix=/usr                            \
            --sysconfdir=/etc/ssh                    \
            --with-privsep-path=/var/lib/sshd        \
            --with-default-path=/usr/bin             \
            --with-superuser-path=/usr/sbin:/usr/bin \
            --with-pid-dir=/run                      &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install &&
install -v -m755    contrib/ssh-copy-id /usr/bin     &&

install -v -m644    contrib/ssh-copy-id.1 \
                    /usr/share/man/man1              &&
install -v -m755 -d /usr/share/doc/openssh-10.5p1    &&
install -v -m644    INSTALL LICENCE OVERVIEW README* \
                    /usr/share/doc/openssh-10.5p1
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
echo "PermitRootLogin no" >> /etc/ssh/sshd_config
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: done on the laptop instead: its public key goes into authorized_keys (step "user") ---
# --- block 5 ---
echo "PasswordAuthentication no" >> /etc/ssh/sshd_config &&
echo "KbdInteractiveAuthentication no" >> /etc/ssh/sshd_config
rc=$?; [ $rc -eq 0 ] || { echo "block 5 failed: exit $rc"; exit $rc; }
# --- block 6: skipped: for Linux-PAM only; it is not installed ---
# --- block 7 ---
cd /sources/blfs/blfs-systemd-units-20251204
make install-sshd
rc=$?; [ $rc -eq 0 ] || { echo "block 7 failed: exit $rc"; exit $rc; }
