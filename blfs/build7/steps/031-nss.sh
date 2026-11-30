# BLFS 13.1-systemd, Chapter 4. Security: NSS-3.126 (page "nss")
# main: https://archive.mozilla.org/pub/security/nss/releases/NSS_3_126_RTM/src/nss-3.126.tar.gz  md5 0ca322cec564a53ac5a59ce130d96f46
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/nss-standalone-1.patch
# Required: NSPR-4.40
# Recommended: p11-kit-0.26.5 (runtime)
# --- block 0 ---
patch -Np1 -i ../nss-standalone-1.patch &&

cd nss &&

make BUILD_OPT=1                      \
  NSPR_INCLUDE_DIR=/usr/include/nspr  \
  USE_SYSTEM_ZLIB=1                   \
  ZLIB_LIBS=-lz                       \
  NSS_ENABLE_WERROR=0                 \
  NSS_USE_SYSTEM_SQLITE=1             \
  $([ $(uname -m) = x86_64 ] && echo USE_64=1)
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
cd ../dist                                         &&

install -v -m755 Linux*/lib/*.so  /usr/lib         &&
install -v -m644 Linux*/lib/*.chk /usr/lib         &&

install -v -m755 -d               /usr/include/nss &&
cp -v -RL {public,private}/nss/*  /usr/include/nss &&

install -v -m755 Linux*/bin/{certutil,nss-config,pk12util} /usr/bin &&

install -v -m644 Linux*/lib/pkgconfig/nss.pc  /usr/lib/pkgconfig
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ln -sfv ./pkcs11/p11-kit-trust.so /usr/lib/libnssckbi.so
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
