# --- block 0 ---
python3 -c 'from pty import spawn; spawn(["echo", "ok"])'
# --- block 1 ---
patch -Np1 -i ../expect-5.45.4-gcc15-1.patch
# --- block 2 ---
./configure --prefix=/usr           \
            --with-tcl=/usr/lib     \
            --enable-shared         \
            --disable-rpath         \
            --mandir=/usr/share/man \
            --with-tclinclude=/usr/include
# --- block 3 ---
make
# --- block 4: test suite skipped ---
# --- block 5 ---
make install
ln -svf expect5.45.4/libexpect5.45.4.so /usr/lib
