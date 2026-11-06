# --- block 0 ---
sed -i '/install -m.*STA/d' libcap/Makefile
# --- block 1 ---
make prefix=/usr lib=lib
# --- block 2: test suite skipped ---
# --- block 3 ---
make prefix=/usr lib=lib install
