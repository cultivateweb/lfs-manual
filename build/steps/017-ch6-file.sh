# --- block 0 ---
mkdir build
pushd build
  ../configure --disable-bzlib      \
               --disable-libseccomp \
               --disable-xzlib      \
               --disable-zlib
  make
popd
# --- block 1 ---
./configure --prefix=/usr --host=$LFS_TGT --build=$(./config.guess)
# --- block 2 ---
make FILE_COMPILE=$(pwd)/build/src/file
# --- block 3 ---
make DESTDIR=$LFS install
# --- block 4 ---
rm -v $LFS/usr/lib/libmagic.la
