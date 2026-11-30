# BLFS 13.1-systemd, Chapter 49. Extensible Markup Language (XML): xmlto-0.0.29 (page "xmlto")
# main: https://pagure.io/xmlto/archive/0.0.29/xmlto-0.0.29.tar.gz  md5 556f2642cdcd005749bd4c08bc621c37
# Required: docbook-xml-4.5 , docbook-xsl-nons-1.79.2 , and libxslt-1.1.45
# Optional (for DVI, PDF, and postscript backend post-processing): fop-2.11 , dblatex , and PassiveTeX | Optional (for text backend post-processing): One of Links-2.30 , Lynx-2.9.3 , W3m , or ELinks
# --- block 0 ---
autoreconf -fiv                                  &&
LINKS="/usr/bin/links" ./configure --prefix=/usr &&

make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
