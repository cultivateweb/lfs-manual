# BLFS 13.1-systemd, Chapter 24. Graphical Environments: xterm-411 (page "xterm2")
# main: https://invisible-mirror.net/archives/xterm/xterm-411.tgz  md5 08193f9b11db32c37aad00be4e386933
# Required: luit-20250912 | Required (at runtime): A monospace TTF or OTF font such as Dejavu fonts
# Optional: Emacs-31.1 , Valgrind-3.27.1 and man2html
# --- block 0 ---
sed -i '/v0/{n;s/new:/new:kb=^?:/}' termcap &&
printf '\tkbs=\\177,\n' >> terminfo &&

TERMINFO=/usr/share/terminfo \
./configure $XORG_CONFIG     \
            --with-app-defaults=/etc/X11/app-defaults &&

make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&

mkdir -pv /usr/share/applications &&
cp -v *.desktop /usr/share/applications/
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
cat >> /etc/X11/app-defaults/XTerm << "EOF"
*VT100*locale: true
*VT100*faceName: Monospace
*VT100*faceSize: 10
*backarrowKeyIsErase: true
*ptyInitialErase: true
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
