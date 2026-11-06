# --- block 0 ---
./configure --prefix=/usr
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
# --- block 4 ---
rm -fv /usr/lib/libltdl.a
