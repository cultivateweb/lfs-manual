# BLFS 13.1-systemd, Chapter 13. Programming: Ruby-4.0.6 (page "ruby")
# main: https://cache.ruby-lang.org/pub/ruby/4.0/ruby-4.0.6.tar.xz  md5 8f4fd877f03cef92dce10c5e16867f2f
# Required: libyaml-0.2.5
# Optional: Doxygen-1.18.0 , Graphviz-15.1.1 , rustc-1.97.1 , Tk-8.6.18 , Valgrind-3.27.1 , Berkeley DB (deprecated) and DTrace
# --- block 0 ---
./configure --prefix=/usr         \
            --disable-rpath       \
            --enable-shared       \
            --without-valgrind    \
            --without-baseruby    \
            ac_cv_func_qsort_r=no \
            --docdir=/usr/share/doc/ruby-4.0.6 &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the CAPI documents, optional ("Optionally") ---
# --- block 2 ---
XDG_DATA_HOME=/tmp make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: only for Ruby-On-Rails applications after an upgrade of Ruby; there are none ---
