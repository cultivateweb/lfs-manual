# --- block 0 ---
python3 -m zipfile -e ../sqlite-doc-3530400.zip .
# --- block 1 ---
./configure --prefix=/usr     \
            --disable-static  \
            --enable-fts{4,5} \
            CPPFLAGS="-D SQLITE_ENABLE_COLUMN_METADATA=1 \
                      -D SQLITE_ENABLE_UNLOCK_NOTIFY=1   \
                      -D SQLITE_ENABLE_DBSTAT_VTAB=1     \
                      -D SQLITE_SECURE_DELETE=1"
# --- block 2 ---
make LDFLAGS.rpath=""
# --- block 3 ---
make install
# --- block 4 ---
cp -v -R sqlite-doc-3530400 -T /usr/share/doc/sqlite-3.53.4
