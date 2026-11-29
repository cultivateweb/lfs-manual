# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: x265-4.2 (page "x265")
# main: https://bitbucket.org/multicoreware/x265_git/downloads/x265_4.2.tar.gz  md5 0a7edcf495aba9f320047d61647d610b
# Required: CMake-4.4.2
# Recommended: NASM-3.02
# Optional: numactl
# --- block 0 ---
sed -i 's/FORMAT_ELF/UNIX64 \&\& FORMAT_ELF/' source/common/x86/cpu-a.asm
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir bld &&
cd    bld &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D GIT_ARCHETYPE=1           \
      -W no-author                 \
      ../source                    &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
make install &&
rm -vf /usr/lib/libx265.a
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
