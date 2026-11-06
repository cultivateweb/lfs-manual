# --- block 0 ---
./config --prefix=/usr         \
         --openssldir=/etc/ssl \
         --libdir=lib          \
         shared                \
         zlib-dynamic
# --- block 1 ---
make
# --- block 2: test suite skipped ---
# --- block 3 ---
make INSTALL_LIBS= MANSUFFIX=ssl install
# --- block 4 ---
mv -v /usr/share/doc/openssl /usr/share/doc/openssl-4.0.1
# --- block 5 ---
cp -vfr doc/* /usr/share/doc/openssl-4.0.1
