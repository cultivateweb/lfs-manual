# BLFS 13.1-systemd, Chapter 13. Programming: File::ShareDir::Install-0.14 (page "perl-file-sharedir-install")
# main: https://cpan.metacpan.org/authors/id/E/ET/ETHER/File-ShareDir-Install-0.14.tar.gz  md5 bac4d924f3d863b00648ab56ec0dcbdc
# --- block 0 ---
perl Makefile.PL &&
make             &&
make test
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
