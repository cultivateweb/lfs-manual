# --- block 0 ---
./configure --disable-shared
# --- block 1 ---
make
# --- block 2 ---
cp -v gettext-tools/src/{msgfmt,msgmerge,xgettext} /usr/bin
