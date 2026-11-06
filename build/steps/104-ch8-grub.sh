# --- block 0 ---
unset {C,CPP,CXX,LD}FLAGS
# --- block 1 ---
sed 's/--image-base/--nonexist-linker-option/' -i configure
# --- block 2 ---
./configure --prefix=/usr     \
            --sysconfdir=/etc \
            --disable-efiemu  \
            --disable-werror
# --- block 3 ---
make
# --- block 4 ---
make install
# --- block 5: skipped, optional or not for this setup ---
# --- block 6: skipped, optional or not for this setup ---
# --- block 7: skipped, optional or not for this setup ---
# --- block 8: skipped, optional or not for this setup ---
# --- block 9: skipped, optional or not for this setup ---
# --- block 10: skipped, optional or not for this setup ---
# --- block 11: skipped, optional or not for this setup ---
# --- block 12: skipped, optional or not for this setup ---
