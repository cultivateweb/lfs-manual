# BLFS 13.1-systemd, Chapter 13. Programming: Git-2.55.0 (page "git")
# main: https://www.kernel.org/pub/software/scm/git/git-2.55.0.tar.xz  md5 758c02a1b621cc0868ee0a0d99573e6b
# Recommended: cURL-8.21.0 (needed to use Git over http, https, ftp or ftps) and rustc-1.97.1
# Optional: Apache-2.4.68 (for some tests), Fcron-3.4.1 (runtime, for scheduling git maintenance jobs), GnuPG-2.5.21 (runtime, may be used to sign Git commits or tags, or verify the signatures of them), OpenSSH-10.5p1 (runtime, needed to use Git over ssh), Subversion-1.14.5 with Perl bindings (runtime
# --- block 0 ---
./configure --prefix=/usr                   \
            --with-gitconfig=/etc/gitconfig \
            --with-python=python3           \
            --with-libpcre2                 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: html documentation, needs asciidoc ---
# --- block 2: skipped: man pages, need asciidoc and xmlto ---
# --- block 3 ---
make perllibdir=/usr/lib/perl5/5.44/site_perl install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: installs the man pages of block 2, which are not made ---
# --- block 5: skipped: installs the html documentation of block 1, which is not made ---
# --- block 6: skipped: man pages downloaded separately, optional ---
# --- block 7: skipped: html documentation downloaded separately, optional ---
# --- block 8: skipped: sorts the html documentation, which is not installed ---
