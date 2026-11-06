# --- block 0 ---
rm -v man3/crypt*
# --- block 1 ---
make -R GIT=false prefix=/usr install
