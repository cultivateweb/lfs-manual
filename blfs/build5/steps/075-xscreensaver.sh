# BLFS 13.1-systemd, Chapter 41. Other X-based Programs: XScreenSaver-6.15 (page "xscreensaver")
# main: https://www.jwz.org/xscreensaver/xscreensaver-6.15.tar.gz  md5 65cd8d94841019763e1246df097612ff
# Required: GTK-3.24.52 , Intltool-0.51.0 , and Xorg Applications
# Recommended: GLU-9.0.3
# Optional: GDM-50.2 , FFmpeg-9.0.1 , Linux-PAM-1.7.2 , MIT Kerberos V5-1.22.2 , and GLE
# --- block 0 ---
./configure --prefix=/usr --with-systemd &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
cat > /etc/pam.d/xscreensaver << "EOF"
# Begin /etc/pam.d/xscreensaver

auth    include system-auth
account include system-account

# End /etc/pam.d/xscreensaver
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
