# BLFS 13.1-systemd, Chapter 13. Programming: XML::Parser-2.59 (page "perl-xml-parser")
# main: https://www.cpan.org/authors/id/T/TO/TODDR/XML-Parser-2.59.tar.gz  md5 f483e6b8541d60a84e4bf50803e476bc
# XML::Parser Dependencies: File-ShareDir-1.118
# --- block 0 ---
perl Makefile.PL &&
make             &&
make test
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
