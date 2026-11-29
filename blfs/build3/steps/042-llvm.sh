# BLFS 13.1-systemd, Chapter 13. Programming: LLVM-22.1.8 (page "llvm")
# main: https://github.com/llvm/llvm-project/releases/download/llvmorg-22.1.8/llvm-project-22.1.8.src.tar.xz  md5 69065494ebcb1150b2a329c1b3db7584
# required patch: https://www.linuxfromscratch.org/patches/blfs/13.1/llvm-22.1.8-upstream_fix-1.patch
# Required: CMake-4.4.2
# Optional: Doxygen-1.18.0 , git-2.55.0 , Graphviz-15.1.1 , libunwind-1.8.3 , libxml2-2.15.3 , psutil-7.2.2 (for tests), Pygments-2.20.0 , PyYAML-6.0.3 (for tests), rsync-3.5.0 (for tests), sphinx-9.1.0 , Systemd-261.2 (rebuilt with PAM, for tests), texlive-20260301 (or install-tl-unx ), Valgrind-3.27
# --- block 0 ---
patch -Np1 -i ../llvm-22.1.8-upstream_fix-1.patch
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
grep -rl '#!.*python$' | xargs sed -i '1s/python$/python3/'
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
sed 's/utility/tool/' -i llvm/utils/FileCheck/CMakeLists.txt
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
mkdir -pv /etc/clang &&
for i in clang clang++; do
  echo -fstack-protector-strong > /etc/clang/$i.cfg
done
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
mkdir -v llvm/build &&
cd       llvm/build &&

CC=gcc CXX=g++                               \
cmake -D CMAKE_INSTALL_PREFIX=/usr           \
      -D CMAKE_SKIP_INSTALL_RPATH=ON         \
      -D LLVM_ENABLE_FFI=ON                  \
      -D CMAKE_BUILD_TYPE=Release            \
      -D LLVM_BUILD_LLVM_DYLIB=ON            \
      -D LLVM_LINK_LLVM_DYLIB=ON             \
      -D LLVM_ENABLE_RTTI=ON                 \
      -D LLVM_TARGETS_TO_BUILD="host;AMDGPU" \
      -D LLVM_ENABLE_PROJECTS=clang          \
      -D LLVM_ENABLE_RUNTIMES=compiler-rt    \
      -D LLVM_BINUTILS_INCDIR=/usr/include   \
      -D LLVM_INCLUDE_BENCHMARKS=OFF         \
      -D CLANG_DEFAULT_PIE_ON_LINUX=ON       \
      -D CLANG_CONFIG_FILE_SYSTEM_DIR=/etc/clang \
      -W no-author -G Ninja ..               &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5: skipped: the test suite, which is not run ---
# --- block 6 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 6 failed: exit $rc"; exit $rc; }
