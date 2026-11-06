# --- block 0 ---
patch -Np1 -i ../kbd-2.10.0-backspace-1.patch
# --- block 1 ---
sed -i '/RESIZECONS_PROGS=/s/yes/no/' configure
sed -i 's/resizecons.8 //' docs/man/man8/Makefile.in
# --- block 2 ---
./configure --prefix=/usr --disable-vlock
# --- block 3 ---
make
# --- block 4: test suite skipped ---
# --- block 5 ---
make install
# --- block 6 ---
cp -R -v docs/doc -T /usr/share/doc/kbd-2.10.0
