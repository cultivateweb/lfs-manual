# --- block 0 ---
mkdir -v build
cd       build
# --- block 1 ---
../libstdc++-v3/configure      \
    --host=$LFS_TGT            \
    --build=$(../config.guess) \
    CXX=$LFS_TGT-gcc           \
    --prefix=/usr              \
    --disable-multilib         \
    --disable-nls              \
    --disable-libstdcxx-pch    \
    --with-gxx-include-dir=/tools/$LFS_TGT/include/c++/16.2.0
# --- block 2 ---
make
# --- block 3 ---
make DESTDIR=$LFS install
# --- block 4 ---
rm -v $LFS/usr/lib/lib{stdc++{,exp,fs},supc++}.la
