# BLFS 13.1-systemd, Chapter 4. Security: CrackLib-2.10.3 (page "cracklib")
# main: https://github.com/cracklib/cracklib/releases/download/v2.10.3/cracklib-2.10.3.tar.xz  md5 e8ea2b86de774fc09fdd0f2829680b19
# extra: https://github.com/cracklib/cracklib/releases/download/v2.10.3/cracklib-words-2.10.3.xz  md5 f27804022dbf2682a7f7c353317f9a53
# --- block 0 ---

./configure --prefix=/usr    \
            --disable-static \
            --with-default-dict=/usr/lib/cracklib/pw_dict &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
xzcat ../cracklib-words-2.10.3.xz \
                       > /usr/share/dict/cracklib-words       &&
ln -v -sf cracklib-words /usr/share/dict/words                &&
echo $(hostname) >>      /usr/share/dict/cracklib-extra-words &&
install -v -m755 -d      /usr/lib/cracklib                    &&

create-cracklib-dict     /usr/share/dict/cracklib-words \
                         /usr/share/dict/cracklib-extra-words
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: a test, "If desired" ---
# --- block 4: skipped: a test of the Python module, "If desired" ---
