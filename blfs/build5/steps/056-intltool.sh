# BLFS 13.1-systemd, Chapter 11. General Utilities: Intltool-0.51.0 (page "intltool")
# main: http://launchpad.net/intltool/trunk/0.51.0/+download/intltool-0.51.0.tar.gz  md5 12e517cac2b57a0121cda351570f1e63
# Required: XML-Parser-2.59
# --- block 0 ---
sed -i 's:\\\${:\\\$\\{:' intltool-update.in
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install &&
install -v -m644 -D doc/I18N-HOWTO -t /usr/share/doc/intltool-0.51.0
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
