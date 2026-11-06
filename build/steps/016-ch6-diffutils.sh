# --- block 0 ---
./configure --prefix=/usr   \
            --host=$LFS_TGT \
            gl_cv_func_strcasecmp_works=yes \
            --build=$(./build-aux/config.guess)
# --- block 1 ---
make
# --- block 2 ---
make DESTDIR=$LFS install
