# --- block 0 ---
patch -Np1 -i ../coreutils-9.11-i18n-1.patch
# --- block 1 ---
autoreconf -fv
automake -af
FORCE_UNSAFE_CONFIGURE=1 ./configure \
            --prefix=/usr
# --- block 2 ---
make
# --- block 3: test suite skipped ---
# --- block 4: test suite skipped ---
# --- block 5: test suite skipped ---
# --- block 6: test suite skipped ---
# --- block 7: test suite skipped ---
# --- block 8 ---
make install
# --- block 9 ---
mv -v /usr/bin/chroot /usr/sbin
mv -v /usr/share/man/man1/chroot.1 /usr/share/man/man8/chroot.8
sed -i 's/"1"/"8"/' /usr/share/man/man8/chroot.8
