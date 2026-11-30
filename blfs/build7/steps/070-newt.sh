# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: newt-0.52.25 (page "newt")
# main: https://releases.pagure.org/newt/newt-0.52.25.tar.gz  md5 cca66ed1d8774fb9e3f6a33525de416d
# Required: popt-1.19 and slang-2.3.3
# Recommended: GPM-1.20.7 (runtime)
# --- block 0 ---
sed -e '/install -m 644 $(LIBNEWT)/ s/^/#/' \
    -e '/$(LIBNEWT):/,/rv/ s/^/#/'          \
    -e 's/$(LIBNEWT)/$(LIBNEWTSH)/g'        \
    -i Makefile.in                          &&

./configure --prefix=/usr      \
            --with-gpm-support &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
