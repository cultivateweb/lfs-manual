# BLFS 13.1-systemd, Chapter 11. General Utilities: pinentry-1.3.3 (page "pinentry")
# main: https://www.gnupg.org/ftp/gcrypt/pinentry/pinentry-1.3.3.tar.bz2  md5 59a65644180ac2a43a1235d698515b36
# Required: libassuan-3.0.2 and libgpg-error-1.61
# Optional: Emacs-31.1 , FLTK-1.3.11 , Gcr-4.4.0.1 (or Gcr-3.41.2 ), KDE Frameworks-6.29.0 , libsecret-0.21.7 , and efl
# --- block 0 ---
./configure --prefix=/usr          \
            --enable-pinentry-tty  &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
