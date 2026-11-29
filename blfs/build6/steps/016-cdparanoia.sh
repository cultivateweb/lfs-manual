# BLFS 13.1-systemd, Chapter 43. Audio Utilities: CDParanoia-III-10.2 (page "cdparanoia")
# main: https://downloads.xiph.org/releases/cdparanoia/cdparanoia-III-10.2.src.tgz  md5 b304bbe8ab63373924a744eac9ebc652
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/cdparanoia-III-10.2-gcc_fixes-1.patch
# --- block 0 ---
patch -Np1 -i ../cdparanoia-III-10.2-gcc_fixes-1.patch &&
./configure --prefix=/usr --mandir=/usr/share/man &&
make -j1
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install &&
chmod -v 755 /usr/lib/libcdda_*.so.0.10.2 &&
rm -fv /usr/lib/libcdda_*.a
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
