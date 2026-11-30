# BLFS 13.1-systemd, Chapter 13. Programming: Cbindgen-0.29.4 (page "cbindgen")
# main: https://github.com/mozilla/cbindgen/archive/v0.29.4/cbindgen-0.29.4.tar.gz  md5 7e790e024bc678ad1b4431b0350679e9
# Required: rustc-1.97.1
# --- block 0 ---
cargo build --release
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
install -Dm755 target/release/cbindgen /usr/bin/
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
