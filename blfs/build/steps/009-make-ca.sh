# BLFS 13.1-systemd, Chapter 4. Security: make-ca-1.16.1 (page "make-ca")
# main: https://github.com/lfs-book/make-ca/archive/v1.16.1/make-ca-1.16.1.tar.gz  md5 bf9cea2d24fc5344d4951b49f275c595
# Required: p11-kit-0.26.5 (runtime, built after libtasn1-4.21.0 , required in the following instructions to generate certificate stores from trust anchors, and each time make-ca is run)
# Optional (runtime): nss-3.126 (to generate a shared NSSDB)
# --- block 0 ---
sed '/mktemp/s/-t //' -i make-ca
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&
install -vdm755 /etc/ssl/local
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
/usr/sbin/make-ca -g
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
systemctl enable update-pki.timer
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: example: adding the CAcert roots ---
# --- block 5: skipped: example: distrusting a CA ---
# --- block 6: skipped: sets the variable for the current shell only; block 7 sets it for every login ---
# --- block 7 ---
mkdir -pv /etc/profile.d &&
cat > /etc/profile.d/pythoncerts.sh << "EOF"
# Begin /etc/profile.d/pythoncerts.sh

export _PIP_STANDALONE_CERT=/etc/pki/tls/certs/ca-bundle.crt

# End /etc/profile.d/pythoncerts.sh
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 7 failed: exit $rc"; exit $rc; }
