# BLFS 13.1-systemd, Chapter 10. Graphics and Font Libraries: harfBuzz-14.3.1 (page "harfbuzz")
# main: https://github.com/harfbuzz/harfbuzz/releases/download/14.3.1/harfbuzz-14.3.1.tar.xz  md5 4baccda978c92e5f27702ed8b3ceefa7
# Recommended: FreeType-2.14.3 , GLib-2.88.3 (required for Pango; GObject Introspection required for building GNOME), Graphite2-1.3.14 (required for building texlive-20260301 or LibreOffice-26.2.5.2 with system harfbuzz), and ICU-78.3
# Optional: Cairo-1.18.4 (circular: build cairo and all its recommended dependencies, including harfbuzz, first, then rebuild harfbuzz if the cairo backend is needed), git-2.55.0 , GTK-Doc-1.36.1 , GLEW-2.3.1 , Mesa-26.1.7 , and glfw (all three for the hb-gpu utility), FontTools (Python 3 module, for 
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..             \
      --prefix=/usr        \
      --buildtype=release  \
      -D graphite2=enabled &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
