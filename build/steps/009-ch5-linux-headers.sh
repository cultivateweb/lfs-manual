# --- block 0 ---
make mrproper
# --- block 1 ---
make headers
find usr/include -type f ! -name '*.h' -delete
cp -rv usr/include $LFS/usr
