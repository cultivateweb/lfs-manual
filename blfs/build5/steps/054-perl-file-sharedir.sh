# BLFS 13.1-systemd, Chapter 13. Programming: File::ShareDir-1.118 (page "perl-file-sharedir")
# main: https://cpan.metacpan.org/authors/id/R/RE/REHSACK/File-ShareDir-1.118.tar.gz  md5 0084f730f4e3d4d89703d92b3ea82f54
# File::ShareDir Dependencies: Class-Inspector-1.36 and File-ShareDir-Install-0.14
# --- block 0 ---
perl Makefile.PL &&
make             &&
make test
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
