# BLFS 13.1-systemd, Chapter 9. General Libraries: libxslt-1.1.45 (page "libxslt")
# main: https://download.gnome.org/sources/libxslt/1.1/libxslt-1.1.45.tar.xz  md5 84bb3f6ba7f5ee98af5dcd72e828c73e
# Required: libxml2-2.15.3
# Recommended (at runtime): docbook-xml-4.5 and docbook-xsl-nons-1.79.2
# Optional: libgcrypt-1.12.2 (only needed for the deprecated EXSLT crypto extension, see Command Explanations)
# --- block 0 ---
./configure --prefix=/usr    \
            --disable-static \
            --without-python \
            --docdir=/usr/share/doc/libxslt-1.1.45 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
