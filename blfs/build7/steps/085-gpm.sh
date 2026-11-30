# BLFS 13.1-systemd, Chapter 12. System Utilities: GPM-1.20.7 (page "gpm")
# main: https://anduin.linuxfromscratch.org/BLFS/gpm/gpm-1.20.7.tar.bz2  md5 bf84143905a6a903dbd4d4b911a2a2b8
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/gpm-1.20.7-consolidated-1.patch
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/gpm-1.20.7-gcc15_fixes-1.patch
# Optional: texlive-20260301 (for documentation)
# --- block 0 ---
patch -Np1 -i ../gpm-1.20.7-consolidated-1.patch                &&
patch -Np1 -i ../gpm-1.20.7-gcc15_fixes-1.patch                 &&
./autogen.sh                                                    &&
./configure --prefix=/usr --sysconfdir=/etc ac_cv_path_emacs=no &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: the manual in more formats, needs texlive ---
# --- block 2 ---
make install                                          &&

install-info --dir-file=/usr/share/info/dir           \
             /usr/share/info/gpm.info                 &&

rm -fv /usr/lib/libgpm.a                              &&
ln -sfv libgpm.so.2.1.0 /usr/lib/libgpm.so            &&
install -v -m644 conf/gpm-root.conf /etc              &&

install -v -m755 -d /usr/share/doc/gpm-1.20.7/support &&
install -v -m644    doc/support/*                     \
                    /usr/share/doc/gpm-1.20.7/support &&
install -v -m644    doc/{FAQ,HACK_GPM,README*}        \
                    /usr/share/doc/gpm-1.20.7
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: installs the manual of block 1, which is not made ---
# --- block 4 ---
cd /sources/blfs/blfs-systemd-units-20251204
make install-gpm
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5: skipped: only "If the mentioned parameters don't suit your needs"; they suit: /dev/input/mice is the kernel's mouse interface (INPUT_MOUSEDEV) ---
