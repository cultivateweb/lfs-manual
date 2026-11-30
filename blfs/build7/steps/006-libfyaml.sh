# BLFS 13.1-systemd, Chapter 9. General Libraries: libfyaml-0.9.6 (page "libfyaml")
# main: https://github.com/pantoniou/libfyaml/releases/download/v0.9.6/libfyaml-0.9.6.tar.gz  md5 f6d3756a80cb1ff99714e510cf4ce13d
# Recommended: libyaml-0.2.5 (for YAML 0.1 support)
# Optional: git-2.55.0 , LLVM-22.1.8 (with Clang), sphinx-9.1.0 and sphinx_rtd_theme-3.1.0 (for documentation), docker , jq , and check (for additional tests)
# --- block 0 ---
./configure --prefix=/usr --disable-static --without-libclang &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
