# BLFS 13.1-systemd, Chapter 49. Extensible Markup Language (XML): docbook-xsl-nons-1.79.2 (page "docbook-xsl")
# main: https://github.com/docbook/xslt10-stylesheets/releases/download/release/1.79.2/docbook-xsl-nons-1.79.2.tar.bz2  md5 2666d1488d6ced1551d15f31d7ed8c38
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/docbook-xsl-nons-1.79.2-stack_fix-1.patch
# extra: https://github.com/docbook/xslt10-stylesheets/releases/download/release/1.79.2/docbook-xsl-doc-1.79.2.tar.bz2  md5 62375ca864fc198cb2b17d98209d0b8c
# Recommended (at runtime): libxml2-2.15.3
# Optional (all used at runtime): apache-ant-1.10.17 (to produce “ webhelp ” documents), libxslt-1.1.45 (or any other XSLT processor), to process Docbook documents, Ruby-4.0.6 (to utilize the “ epub ” stylesheets), Zip-3.0 (to produce “ epub3 ” documents), and Saxon6 and Xerces2 Java (used with apache
# --- block 0 ---
patch -Np1 -i ../docbook-xsl-nons-1.79.2-stack_fix-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: documentation, optional ---
# --- block 2 ---
install -v -m755 -d /usr/share/xml/docbook/xsl-stylesheets-nons-1.79.2 &&

cp -v -R VERSION assembly common eclipse epub epub3 extensions fo        \
         highlighting html htmlhelp images javahelp lib manpages params  \
         profiling roundtrip slides template tests tools webhelp website \
         xhtml xhtml-1_1 xhtml5                                          \
    /usr/share/xml/docbook/xsl-stylesheets-nons-1.79.2 &&

ln -svf VERSION /usr/share/xml/docbook/xsl-stylesheets-nons-1.79.2/VERSION.xsl &&

install -v -m644 -D README \
                    /usr/share/doc/docbook-xsl-nons-1.79.2/README.txt &&

install -v -m644    RELEASE-NOTES* NEWS* \
                    /usr/share/doc/docbook-xsl-nons-1.79.2
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: documentation, optional ---
# --- block 4 ---
(set -e

 install -v -d -m755 /etc/xml
 [ -e /etc/xml/catalog ] || xmlcatalog --noout --create /etc/xml/catalog

 for uri in http{,s}://cdn.docbook.org/release/xsl-nons/{1.79.2,current} \
            http://docbook.sourceforge.net/release/xsl/current; do
   for rewrite in System URI; do
     xmlcatalog --noout --add "rewrite$rewrite"             \
       "$uri"                                               \
       "/usr/share/xml/docbook/xsl-stylesheets-nons-1.79.2" \
       /etc/xml/catalog
   done
 done)
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5: skipped: example: another version of the stylesheets, which nothing here needs ---
