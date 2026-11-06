# --- block 0 ---
make prefix=/usr
# --- block 1: test suite skipped ---
# --- block 2 ---
make prefix=/usr install
# --- block 3 ---
rm -v /usr/lib/libzstd.a
