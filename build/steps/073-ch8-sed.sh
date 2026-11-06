# --- block 0 ---
./configure --prefix=/usr
# --- block 1 ---
make
make html
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
install -vDm644 doc/sed.html -t /usr/share/doc/sed-4.10
