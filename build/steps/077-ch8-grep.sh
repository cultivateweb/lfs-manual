# --- block 0 ---
sed -i "s/echo/#echo/" src/egrep.sh
# --- block 1 ---
./configure --prefix=/usr
# --- block 2 ---
make
# --- block 3: test suite skipped ---
# --- block 4 ---
make install
