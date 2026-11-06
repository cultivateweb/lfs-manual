# --- block 0 ---
sed -i '/MV.*old/d' Makefile.in
sed -i '/{OLDSUFF}/c:' support/shlib-install
# --- block 1 ---
sed -i 's/-Wl,-rpath,[^ ]*//' support/shobj-conf
# --- block 2 ---
sed -e '270a\
     else\
       chars_avail = 1;'      \
    -e '288i\   result = -1;' \
    -i.orig input.c
# --- block 3 ---
./configure --prefix=/usr    \
            --disable-static \
            --with-curses    \
            --docdir=/usr/share/doc/readline-8.3
# --- block 4 ---
make SHLIB_LIBS="-lncursesw"
# --- block 5 ---
make install
# --- block 6 ---
install -v -m644 doc/*.{ps,pdf,html,dvi} /usr/share/doc/readline-8.3
