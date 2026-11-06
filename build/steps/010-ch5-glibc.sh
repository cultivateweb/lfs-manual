# --- block 0 ---
case $(uname -m) in
    i?86)   ln -sfv ld-linux.so.2 $LFS/lib/ld-lsb.so.3
    ;;
    x86_64) ln -sfv ../lib/ld-linux-x86-64.so.2 $LFS/lib64
            ln -sfv ../lib/ld-linux-x86-64.so.2 $LFS/lib64/ld-lsb-x86-64.so.3
    ;;
esac
# --- block 1 ---
patch -Np1 -i ../glibc-fhs-1.patch
# --- block 2 ---
patch -Np1 -i ../glibc-2.44-upstream_fixes-1.patch
# --- block 3 ---
mkdir -v build
cd       build
# --- block 4 ---
echo "rootsbindir=/usr/sbin" > configparms
# --- block 5 ---
../configure                             \
      --prefix=/usr                      \
      --host=$LFS_TGT                    \
      --build=$(../scripts/config.guess) \
      --disable-nscd                     \
      libc_cv_slibdir=/usr/lib           \
      --enable-kernel=5.10
# --- block 6 ---
make
# --- block 7 ---
make DESTDIR=$LFS install
# --- block 8 ---
sed '/RTLDLIST=/s@/usr@@g' -i $LFS/usr/bin/ldd
# --- block 9 ---
echo 'int main(){}' | $LFS_TGT-gcc -x c - -v -Wl,--verbose &> dummy.log
$LFS_TGT-readelf -l a.out | grep ': /lib'
# --- block 10 ---
grep -E -o "$LFS/lib.*/S?crt[1in].*succeeded" dummy.log
# --- block 11 ---
grep -B3 "^ $LFS/usr/include" dummy.log
# --- block 12 ---
grep 'SEARCH.*/usr/lib' dummy.log |sed 's|; |\n|g'
# --- block 13 ---
grep "/lib.*/libc.so.6 " dummy.log
# --- block 14 ---
grep found dummy.log
# --- block 15 ---
rm -v a.out dummy.log
