# BLFS 13.1-systemd, Chapter 4. Security: libpwquality-1.4.5 (page "libpwquality")
# main: https://github.com/libpwquality/libpwquality/releases/download/libpwquality-1.4.5/libpwquality-1.4.5.tar.bz2  md5 6b70e355269aef0b9ddb2b9d17936f21
# Required: CrackLib-2.10.3
# Recommended: Linux-PAM-1.7.2
# --- block 0 ---
./configure --prefix=/usr                      \
            --disable-static                   \
            --with-securedir=/usr/lib/security \
            --disable-python-bindings          &&
make &&
pip3 wheel -w dist --no-build-isolation --no-deps --no-cache-dir $PWD/python
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&
pip3 install --no-index --find-links dist --no-user pwquality
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: optional: checks the strength of new passwords ("To configure the system to use the pam_pwquality module"); GNOME needs the library ---
