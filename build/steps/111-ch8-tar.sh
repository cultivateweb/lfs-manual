# --- block 0 ---
patch -Np1 -i ../tar-1.35-acl_fix-1.patch
# --- block 1 ---
FORCE_UNSAFE_CONFIGURE=1  \
./configure --prefix=/usr
# --- block 2 ---
make
# --- block 3: test suite skipped ---
# --- block 4 ---
make install
make -C doc install-html docdir=/usr/share/doc/tar-1.35
