#!/bin/bash
# Re-runs single Glibc tests in a separate build tree, the way the book suggests for
# tests that timed out: TIMEOUTFACTOR=<factor> make test t=<test name>.
# The main build is not touched: own directory, nothing is installed.
# Usage (inside the chroot): glibc-retest.sh test1 test2 ...
set -e
cd /sources
rm -rf glibc-retest
mkdir glibc-retest
tar -xf glibc-2.44.tar.xz -C glibc-retest --strip-components=1
cd glibc-retest
patch -Np1 -i ../glibc-fhs-1.patch
patch -Np1 -i ../glibc-2.44-upstream_fixes-1.patch
mkdir -v build
cd build
../configure --prefix=/usr                   \
             --disable-werror                \
             --disable-nscd                  \
             libc_cv_slibdir=/usr/lib        \
             --enable-stack-protector=strong \
             --enable-kernel=5.10
make
set +e
echo '=== RESULTS ==='
for t in "$@"; do
  TIMEOUTFACTOR=10 make test t="$t" > "/tmp/retest-${t//\//_}.log" 2>&1
  r=$(head -n1 "$t.test-result" 2>/dev/null)
  echo "${r:-NO RESULT: $t}"
  case "$r" in PASS*) ;; *) tail -n 15 "$t.out" 2>/dev/null ;; esac
done
cd /sources
rm -rf glibc-retest
echo 'RETEST DONE'
