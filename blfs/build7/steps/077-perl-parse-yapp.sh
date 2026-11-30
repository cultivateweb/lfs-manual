# BLFS 13.1-systemd, Chapter 13. Programming: Parse::Yapp-1.21 (page "perl-parse-yapp")
# main: https://www.cpan.org/authors/id/W/WB/WBRASWELL/Parse-Yapp-1.21.tar.gz  md5 69584d5b0f0304bb2a23cffcd982c5de
# --- block 0 ---
perl Makefile.PL &&
make             &&
make test
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
