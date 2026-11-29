# BLFS 13.1-systemd, Chapter 9. General Libraries: icu-78.3 (page "icu")
# main: https://github.com/unicode-org/icu/releases/download/release-78.3/icu4c-78.3-sources.tgz  md5 a7b736b570ef0e180c96a31715a00c78
# Optional: Doxygen-1.18.0 (for documentation)
# --- block 0: skipped: example: which libraries a program needs ---
# --- block 1: skipped: example: which libraries a program uses directly ---
# --- block 2 ---
case $(uname -m) in
  i?86) sed -e "s/U_PLATFORM_IS_LINUX_BASED/__X86_64__ \&\& &/" \
            -i source/test/intltest/ustrtest.cpp ;;
esac
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
cd source                 &&
./configure --prefix=/usr &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
