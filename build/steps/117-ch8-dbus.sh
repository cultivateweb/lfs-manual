# --- block 0 ---
mkdir build
cd    build

meson setup --prefix=/usr --buildtype=release --wrap-mode=nofallback ..
# --- block 1 ---
ninja
# --- block 2: test suite skipped ---
# --- block 3 ---
ninja install
# --- block 4 ---
ln -sfv /etc/machine-id /var/lib/dbus
