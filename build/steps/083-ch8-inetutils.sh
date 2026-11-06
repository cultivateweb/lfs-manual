# --- block 0 ---
sed -i 's/def HAVE_TERMCAP_TGETENT/ 1/' telnet/telnet.c
# --- block 1 ---
./configure --prefix=/usr        \
            --bindir=/usr/bin    \
            --localstatedir=/var \
            --disable-logger     \
            --disable-whois      \
            --disable-rcp        \
            --disable-rexec      \
            --disable-rlogin     \
            --disable-rsh        \
            --disable-servers
# --- block 2 ---
make
# --- block 3: test suite skipped ---
# --- block 4 ---
make install
# --- block 5 ---
mv -v /usr/{,s}bin/ifconfig
