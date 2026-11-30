# BLFS 13.1-systemd, Chapter 13. Programming: unifdef-2.12 (page "unifdef")
# main: https://dotat.at/prog/unifdef/unifdef-2.12.tar.gz  md5 b225312c110cd2600ca7166bd0419751
# --- block 0 ---
sed -i 's/constexpr/unifdef_&/g' unifdef.c
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
sed -i 's/ln -s/ln -sf/' Makefile
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
make prefix=/usr install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
