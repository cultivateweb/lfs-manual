# BLFS 13.1-systemd, Chapter 4. Security: Nettle-4.0 (page "nettle")
# main: https://ftpmirror.gnu.org/nettle/nettle-4.0.tar.gz  md5 144401453f9f35e53938bcacfc59800e
# Optional: Valgrind-3.27.1 (optional for the tests)
# --- block 0 ---
./configure --prefix=/usr --disable-static &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&
chmod   -v   755 /usr/lib/lib{hogweed,nettle}.so &&
install -v -m755 -d /usr/share/doc/nettle-4.0 &&
install -v -m644 nettle.{html,pdf} /usr/share/doc/nettle-4.0
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
