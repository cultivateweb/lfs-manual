# BLFS 13.1-systemd, Chapter 46. Printing: Cups-2.4.19 (page "cups")
# main: https://github.com/OpenPrinting/cups/releases/download/v2.4.19/cups-2.4.19-source.tar.gz  md5 06b7a3921812988cdb3198ff74ae381d
# Required: GnuTLS-3.8.13 | Required (Postinstall): cups-filters-2.0.1
# Recommended: colord-1.4.8 , dbus-1.16.2 , libusb-1.0.30 , Linux-PAM-1.7.2 , and xdg-utils-1.2.1
# Optional: Avahi-0.9-rc5 , libpaper-2.2.8 , PHP-8.5.9 , and Python2 | Optional (Postinstall): Gutenprint-5.3.5 and hplip (HP printers)
# --- block 0 ---
useradd -c "Print Service User" -d /var/spool/cups -g lp -s /bin/false -u 9 lp
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
groupadd -g 19 lpadmin
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: optional: "If you want to add a user to the Cups administrative group" ---
# --- block 3: skipped: only "If you didn't install xdg-utils"; it is installed just before ---
# --- block 4 ---
sed -i '/& ipp->prev)/s/prev/& \&\& ipp->prev->next == *attr/' cups/ipp.c
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5 ---
./configure --libdir=/usr/lib            \
            --with-rundir=/run/cups      \
            --with-system-groups=lpadmin \
            --with-docdir=/usr/share/cups/doc-2.4.19 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 5 failed: exit $rc"; exit $rc; }
# --- block 6 ---
make install &&
ln -svnf ../cups/doc-2.4.19 /usr/share/doc/cups-2.4.19
rc=$?; [ $rc -eq 0 ] || { echo "block 6 failed: exit $rc"; exit $rc; }
# --- block 7 ---
echo "ServerName /run/cups/cups.sock" > /etc/cups/client.conf
rc=$?; [ $rc -eq 0 ] || { echo "block 7 failed: exit $rc"; exit $rc; }
# --- block 8 ---
gtk-update-icon-cache -qtf /usr/share/icons/hicolor
rc=$?; [ $rc -eq 0 ] || { echo "block 8 failed: exit $rc"; exit $rc; }
# --- block 9 ---
cat > /etc/pam.d/cups << "EOF"
# Begin /etc/pam.d/cups

auth    include system-auth
account include system-account
session include system-session

# End /etc/pam.d/cups
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 9 failed: exit $rc"; exit $rc; }
# --- block 10 ---
systemctl enable cups
rc=$?; [ $rc -eq 0 ] || { echo "block 10 failed: exit $rc"; exit $rc; }
