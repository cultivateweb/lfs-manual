# BLFS 13.1-systemd, Chapter 9. General Libraries: SpiderMonkey from firefox-140.14.0 (page "spidermonkey")
# main: https://archive.mozilla.org/pub/firefox/releases/140.14.0esr/source/firefox-140.14.0esr.source.tar.xz  md5 c2eb4ac79de8b34cb3353272bea1cbd3
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/spidermonkey-140.14.0-python_3.14_fixes-1.patch
# Required: Cbindgen-0.29.4 , ICU-78.3 , Which-2.25
# Recommended: LLVM-22.1.8 (with Clang , required for 32-bit systems without SSE2 capabilities)
# --- block 0 ---
patch -Np1 -i ../spidermonkey-140.14.0-python_3.14_fixes-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mountpoint -q /dev/shm || mount -t tmpfs devshm /dev/shm
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
mkdir obj &&
cd    obj &&

MOZBUILD_STATE_PATH=${PWD}/mozbuild          \
../js/src/configure --prefix=/usr            \
                    --disable-debug-symbols  \
                    --disable-jemalloc       \
                    --enable-readline        \
                    --enable-rust-simd       \
                    --with-intl-api          \
                    --with-system-icu        \
                    --with-system-zlib       &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: the test suite, which is not run ---
# --- block 4: skipped: the JIT test suite, which is not run ---
# --- block 5 ---
rm -fv /usr/lib/libmozjs-140.so
rc=$?; [ $rc -eq 0 ] || { echo "block 5 failed: exit $rc"; exit $rc; }
# --- block 6 ---
make install &&
rm -v /usr/lib/libjs_static.ajs &&
sed -i '/@NSPR_CFLAGS@/d' /usr/bin/js140-config
rc=$?; [ $rc -eq 0 ] || { echo "block 6 failed: exit $rc"; exit $rc; }
# --- block 7 ---
sed '$i#define XP_UNIX' -i /usr/include/mozjs-140/js-config.h
rc=$?; [ $rc -eq 0 ] || { echo "block 7 failed: exit $rc"; exit $rc; }
