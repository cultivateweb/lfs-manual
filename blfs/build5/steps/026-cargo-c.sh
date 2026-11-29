# BLFS 13.1-systemd, Chapter 13. Programming: cargo-c-0.10.24 (page "cargo-c")
# main: https://github.com/lu-zero/cargo-c/archive/v0.10.24/cargo-c-0.10.24.tar.gz  md5 b6247bf8f5eac962f001ee8a37f1c25f
# Required: rustc-1.97.1
# Recommended: libssh2-1.11.1
# --- block 0 ---
curl -fLO https://github.com/lu-zero/cargo-c/releases/download/v0.10.24/Cargo.lock
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
export LIBSSH2_SYS_USE_PKG_CONFIG=1    &&
export LIBSQLITE3_SYS_USE_PKG_CONFIG=1 &&

cargo build --release
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
install -vm755 target/release/cargo-{capi,cbuild,cinstall,ctest} /usr/bin/
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
unset LIB{SSH2,SQLITE3}_SYS_USE_PKG_CONFIG
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
