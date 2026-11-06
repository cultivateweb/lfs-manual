# --- block 0 ---
./configure --prefix=/usr
# --- block 1 ---
make
# --- block 2 ---
make install
# --- block 3 ---
rm -fv /usr/lib/libz.a
