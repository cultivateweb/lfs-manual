# --- block 0 (blank filled in / trimmed) ---
PAGE=A4 ./configure --prefix=/usr
# --- block 1 ---
make -j1
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
