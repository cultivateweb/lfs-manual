# --- block 0 ---
CC='gcc -std=c99' ./configure --prefix=/usr -G -O3 -r
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
