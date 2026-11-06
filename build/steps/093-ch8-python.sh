# --- block 0 ---
patch -Np1 -i ../Python-3.14.7-openssl_4-1.patch
# --- block 1 ---
./configure --prefix=/usr          \
            --enable-shared        \
            --with-system-expat    \
            --enable-optimizations \
            --without-static-libpython
# --- block 2 ---
make
# --- block 3: test suite skipped ---
# --- block 4 ---
make install
# --- block 5 ---
cat > /etc/pip.conf << EOF
[global]
root-user-action = ignore
disable-pip-version-check = true
EOF
# --- block 6 ---
install -v -dm755 /usr/share/doc/python-3.14.7/html

tar --strip-components=1  \
    --no-same-owner       \
    --no-same-permissions \
    -C /usr/share/doc/python-3.14.7/html \
    -xvf ../python-3.14.7-docs-html.tar.bz2
