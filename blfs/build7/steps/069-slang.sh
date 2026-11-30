# BLFS 13.1-systemd, Chapter 13. Programming: slang-2.3.3 (page "slang")
# main: https://www.jedsoft.org/releases/slang/slang-2.3.3.tar.bz2  md5 69015c8300088373eb65ffcc6ed4db8c
# Optional: libpng-1.6.58 and Oniguruma
# --- block 0 ---
./configure --prefix=/usr       \
            --sysconfdir=/etc   \
            --with-readline=gnu &&
make -j1 RPATH=
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install_doc_dir=/usr/share/doc/slang-2.3.3   \
     SLSH_DOC_DIR=/usr/share/doc/slang-2.3.3/slsh \
     RPATH= install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
