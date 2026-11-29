# BLFS 13.1-systemd, Chapter 9. General Libraries: libyaml-0.2.5 (page "libyaml")
# main: https://github.com/yaml/libyaml/releases/download/0.2.5/yaml-0.2.5.tar.gz  md5 bb15429d8fb787e7d3f1c83ae129a999
# Optional: Doxygen-1.18.0
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
