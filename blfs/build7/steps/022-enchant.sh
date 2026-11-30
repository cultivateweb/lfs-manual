# BLFS 13.1-systemd, Chapter 9. General Libraries: enchant-2.8.19 (page "enchant")
# main: https://github.com/rrthomas/enchant/releases/download/v2.8.19/enchant-2.8.19.tar.gz  md5 b06fe4ea79687202ec58ce58bd4f5867
# Required: Aspell-0.60.8.2 , GLib-2.88.3 , and Vala-0.56.19
# Optional: dbus-glib-0.114 , Doxygen-1.18.0 , Hspell , Hunspell , Nuspell , Voikko , and unittest-cpp (required for tests)
# --- block 0 ---
./configure --prefix=/usr     \
            --sysconfdir=/etc \
            --disable-static  \
            --docdir=/usr/share/doc/enchant-2.8.19 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: a test of the installation, by hand ---
