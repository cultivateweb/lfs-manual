# BLFS 13.1-systemd, Chapter 11. General Utilities: shared-mime-info-2.5.1 (page "shared-mime-info")
# main: https://gitlab.freedesktop.org/xdg/shared-mime-info/-/archive/2.5.1/shared-mime-info-2.5.1.tar.gz  md5 5f8baa7bac254ea9e65782f754a2880b
# Required: GLib-2.88.3 and libxml2-2.15.3
# Optional: git-2.55.0 (for tests), and xmlto-0.0.29
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr         \
            --buildtype=release   \
            -D update-mimedb=true \
            -D build-tests=false  \
            -D build-spec=false   \
            .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
