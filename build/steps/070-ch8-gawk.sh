# --- block 0 ---
sed -i 's/extras//' Makefile.in
# --- block 1 ---
./configure --prefix=/usr
# --- block 2 ---
make
# --- block 3: test suite skipped ---
# --- block 4 ---
rm -f /usr/bin/gawk-5.4.1
make install
# --- block 5 ---
ln -sv gawk.1 /usr/share/man/man1/awk.1
# --- block 6 ---
install -vDm644 doc/{awkforai.txt,*.{eps,pdf,jpg}} -t /usr/share/doc/gawk-5.4.1
