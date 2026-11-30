# BLFS 13.1-systemd, Chapter 11. General Utilities: ibus-1.5.34 (page "ibus")
# main: https://github.com/ibus/ibus/archive/1.5.34/ibus-1.5.34.tar.gz  md5 7504f9c694d12e3cfe1e9e358f84c21f
# extra, named on the page without a link (UNLINKED in gen_blfs.py): https://www.unicode.org/Public/17.0.0/ucd/UCD.zip
# Required: ISO Codes-4.20.1 and Vala-0.56.19
# Recommended: DConf-0.49.0 , GLib-2.88.3 (with GObject Introspection), GTK-3.24.52 , GTK-4.22.4 , and libnotify-0.8.8
# Optional: gnome-desktop-44.5 (for one test), GTK-Doc-1.36.1 (for generating API documentation), libxkbcommon-1.13.2 , PyGObject-3.56.3 (for ibus-setup ), Wayland-1.26.0 (to build the Wayland support programs), EmojiOne , and libdbusmenu
# --- block 0 ---
python3 -m zipfile -e ../UCD.zip /usr/share/unicode/ucd
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
sed -e 's@/desktop/ibus@/org/freedesktop/ibus@g' \
    -i data/dconf/org.freedesktop.ibus.gschema.xml
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
if ! [ -e /usr/bin/gtkdocize ]; then
  sed '/docs/d;/GTK_DOC/d' -i Makefile.am configure.ac
fi
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
SAVE_DIST_FILES=1 NOCONFIGURE=1 ./autogen.sh &&

./configure --prefix=/usr          \
            --sysconfdir=/etc      \
            --disable-python2      \
            --disable-appindicator \
            --disable-gtk2         \
            --disable-emoji-dict   &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5 ---
gtk-query-immodules-3.0 --update-cache
rc=$?; [ $rc -eq 0 ] || { echo "block 5 failed: exit $rc"; exit $rc; }
