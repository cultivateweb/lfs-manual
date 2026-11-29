# BLFS 13.1-systemd, Chapter 13. Programming: XML::Simple-2.25 (page "perl-xml-simple")
# main: https://www.cpan.org/authors/id/G/GR/GRANTM/XML-Simple-2.25.tar.gz  md5 bb841dce889a26c89a1c2739970e9fbc
# XML::Simple Dependencies: XML-Parser-2.59
# XML::Simple Dependencies: XML-SAX-1.02 (for an alternative parser which will be used if available)
# --- block 0 ---
perl Makefile.PL &&
make             &&
make test
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
