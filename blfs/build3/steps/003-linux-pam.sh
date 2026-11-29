# BLFS 13.1-systemd, Chapter 4. Security: Linux-PAM-1.7.2 (page "linux-pam")
# main: https://github.com/linux-pam/linux-pam/releases/download/v1.7.2/Linux-PAM-1.7.2.tar.xz  md5 934c26eca3fada956356a30489e86291
# extra: https://anduin.linuxfromscratch.org/BLFS/Linux-PAM/Linux-PAM-1.7.2-docs.tar.xz  md5 8b0c69931e4805ee5c297192c46d0e28
# Optional: libnsl-2.0.1 , libtirpc-1.3.7 , rpcsvc-proto-1.4.4 , Berkeley DB (deprecated), libaudit , and libeconf | Optional (To build the Documentation and Man Pages): docbook-xml-5.0 , docbook-xsl-ns-1.79.2 , fop-2.11 (for the PDF format), libxslt-1.1.45 , and Lynx-2.9.3 (for the plain text format)
# --- block 0: skipped: for building the documentation with Lynx; the documentation tools are not installed ---
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup ..        \
  --prefix=/usr       \
  --buildtype=release \
  -D docdir=/usr/share/doc/Linux-PAM-1.7.2 &&

ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: only to run the test suite, which is not run ---
# --- block 3: skipped: removes the file of block 2, which is not made ---
# --- block 4 ---
ninja install &&
chmod -v 4755 /usr/sbin/unix_chkpwd
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5: skipped: pre-built documentation, optional ---
# --- block 6 ---
install -vdm755 /etc/pam.d &&
cat > /etc/pam.d/system-account << "EOF" &&
# Begin /etc/pam.d/system-account

account   required    pam_unix.so

# End /etc/pam.d/system-account
EOF

cat > /etc/pam.d/system-auth << "EOF" &&
# Begin /etc/pam.d/system-auth

auth      required    pam_unix.so

# End /etc/pam.d/system-auth
EOF

cat > /etc/pam.d/system-session << "EOF" &&
# Begin /etc/pam.d/system-session

session   required    pam_unix.so

# End /etc/pam.d/system-session
EOF

cat > /etc/pam.d/system-password << "EOF"
# Begin /etc/pam.d/system-password

# use yescrypt hash for encryption, use shadow, and try to use any
# previously defined authentication token (chosen password) set by any
# prior module.
password  required    pam_unix.so       yescrypt shadow try_first_pass

# End /etc/pam.d/system-password
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 6 failed: exit $rc"; exit $rc; }
# --- block 7 ---
cat > /etc/pam.d/other << "EOF"
# Begin /etc/pam.d/other

auth        required        pam_warn.so
auth        required        pam_deny.so
account     required        pam_warn.so
account     required        pam_deny.so
password    required        pam_warn.so
password    required        pam_deny.so
session     required        pam_warn.so
session     required        pam_deny.so

# End /etc/pam.d/other
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 7 failed: exit $rc"; exit $rc; }
