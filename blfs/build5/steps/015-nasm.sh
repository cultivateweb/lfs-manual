# BLFS 13.1-systemd, Chapter 13. Programming: NASM-3.02 (page "nasm")
# main: https://www.nasm.us/pub/nasm/releasebuilds/3.02/nasm-3.02.tar.xz  md5 31ba022fff8de3065b5bc5ad5559188c
# Optional (for generating documentation):: asciidoc-10.2.1 and xmlto-0.0.29
# --- block 0: skipped: documentation downloaded separately, optional ---
# --- block 1 ---
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: installs the documentation of block 0, which is not unpacked ---
