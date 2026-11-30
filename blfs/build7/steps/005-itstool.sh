# BLFS 13.1-systemd, Chapter 49. Extensible Markup Language (XML): itstool-2.0.7 (page "itstool")
# main: https://github.com/itstool/itstool/archive/2.0.7/itstool-2.0.7.tar.gz  md5 e759b258617a912acce630de3fa43957
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/itstool-2.0.7-lxml-1.patch
# Required: docbook-xml-4.5 and lxml-6.1.1
# --- block 0 ---
patch -Np1 -i ../itstool-2.0.7-lxml-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
PYTHON=/usr/bin/python3 ./autogen.sh --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
