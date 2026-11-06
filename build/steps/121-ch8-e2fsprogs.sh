# --- block 0 ---
mkdir -v build
cd       build
# --- block 1 ---
../configure --prefix=/usr       \
             --sysconfdir=/etc   \
             --enable-elf-shlibs \
             --disable-libblkid  \
             --disable-libuuid   \
             --disable-uuidd     \
             --disable-fsck
# --- block 2 ---
make
# --- block 3: test suite skipped ---
# --- block 4 ---
make install
# --- block 5 ---
rm -fv /usr/lib/{libcom_err,libe2p,libext2fs,libss}.a
# --- block 6 ---
gunzip -v /usr/share/info/libext2fs.info.gz
install-info --dir-file=/usr/share/info/dir /usr/share/info/libext2fs.info
# --- block 7 ---
makeinfo -o      doc/com_err.info ../lib/et/com_err.texinfo
install -v -m644 doc/com_err.info /usr/share/info
install-info --dir-file=/usr/share/info/dir /usr/share/info/com_err.info
# --- block 8: skipped, optional or not for this setup ---
