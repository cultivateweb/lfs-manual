# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: Fontconfig-2.18.3 (page "fontconfig")
# main: https://gitlab.freedesktop.org/api/v4/projects/890/packages/generic/fontconfig/2.18.3/fontconfig-2.18.3.tar.xz  md5 ce819e229ca6fb7d1be47a192d6681a3
# Required: FreeType-2.14.3
# Optional: bubblewrap-0.11.2 (used by some tests), cURL-8.21.0 and libarchive-3.8.9 (both used by some tests for downloading and extracting test files), json-c-0.19 , DocBook-utils-0.6.14 and libxml2-2.15.3 , texlive-20260301 (or install-tl-unx )
# --- block 0 ---
./configure --prefix=/usr        \
            --sysconfdir=/etc    \
            --localstatedir=/var \
            --disable-docs       \
            --docdir=/usr/share/doc/fontconfig-2.18.3 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: pre-generated documentation, optional ---
