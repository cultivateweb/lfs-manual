# --- block 0 ---
case $(uname -m) in
  x86_64)
    sed -e '/m64=/s/lib64/lib/' \
        -i.orig gcc/config/i386/t-linux64
  ;;
esac
# --- block 1 ---
mkdir -v build
cd       build
# --- block 2 ---
../configure --prefix=/usr            \
             LD=ld                    \
             --enable-languages=c,c++ \
             --enable-default-pie     \
             --enable-default-ssp     \
             --enable-host-pie        \
             --enable-targets=all     \
             --disable-multilib       \
             --disable-bootstrap      \
             --disable-fixincludes    \
             --with-system-zlib
# --- block 3 ---
make
# --- block 4: test suite skipped ---
# --- block 5: test suite skipped ---
# --- block 6: test suite skipped ---
# --- block 7 ---
make install
# --- block 8 ---
chown -v -R root:root $(gcc -print-file-name=include){,-fixed}
# --- block 9 ---
ln -svr /usr/bin/cpp /usr/lib
# --- block 10 ---
ln -sv gcc.1 /usr/share/man/man1/cc.1
# --- block 11 ---
ln -sfvr $(gcc -print-prog-name=liblto_plugin.so) /usr/lib/bfd-plugins/
# --- block 12 ---
echo 'int main(){}' | cc -x c - -v -Wl,--verbose &> dummy.log
readelf -l a.out | grep ': /lib'
# --- block 13 ---
grep -E -o '/usr/lib.*/S?crt[1in].*succeeded' dummy.log
# --- block 14 ---
grep -B4 '^ /usr/include' dummy.log
# --- block 15 ---
grep 'SEARCH.*/usr/lib' dummy.log |sed 's|; |\n|g'
# --- block 16 ---
grep "/lib.*/libc.so.6 " dummy.log
# --- block 17 ---
grep found dummy.log
# --- block 18 ---
rm -v a.out dummy.log
# --- block 19 ---
mkdir -pv /usr/share/gdb/auto-load/usr/lib
mv -v /usr/lib/*gdb.py /usr/share/gdb/auto-load/usr/lib
