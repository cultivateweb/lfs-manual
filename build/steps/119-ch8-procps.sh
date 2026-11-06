# --- block 0 ---
./configure --prefix=/usr                           \
            --docdir=/usr/share/doc/procps-ng-4.0.7 \
            --disable-static                        \
            --disable-kill                          \
            --enable-watch8bit                      \
            --with-systemd
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make install
