# --- block 0 ---
mkdir -p build
cd       build

meson setup --prefix=/usr ..    \
            --buildtype=release \
            -D manpages=false
# --- block 1 ---
ninja
# --- block 2 ---
ninja install
