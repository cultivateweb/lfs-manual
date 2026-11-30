# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: yelp-xsl-49.0 (page "yelp-xsl")
# main: https://download.gnome.org/sources/yelp-xsl/49/yelp-xsl-49.0.tar.xz  md5 78a347ceef497c9e83abf7f644a753b0
# Required: libxslt-1.1.45 and itstool-2.0.7
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
