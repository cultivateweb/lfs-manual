# --- block 0 ---
./configure --prefix=/usr        \
            --disable-debuginfod \
            --enable-libdebuginfod=dummy
# --- block 1 ---
make -C lib
make -C libelf
# --- block 2: test suite skipped ---
# --- block 3 ---
make -C libelf install
install -vm644 config/libelf.pc /usr/lib/pkgconfig
rm /usr/lib/libelf.a
