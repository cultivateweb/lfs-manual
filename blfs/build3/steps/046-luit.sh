# BLFS 13.1-systemd, Chapter 24. Graphical Environments: luit-20250912 (page "luit")
# main: https://invisible-mirror.net/archives/luit/luit-20250912.tgz  md5 d03e636d2f919bb21e77aec16a53247d
# Required: Xorg Applications
# --- block 0 ---
./configure $XORG_CONFIG &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
