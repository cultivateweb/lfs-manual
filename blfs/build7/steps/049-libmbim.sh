# BLFS 13.1-systemd, Chapter 9. General Libraries: libmbim-1.34.0 (page "libmbim")
# main: https://gitlab.freedesktop.org/mobile-broadband/libmbim/-/archive/1.34.0/libmbim-1.34.0.tar.gz  md5 e5c2b38c6a79a047b93cb0c9510bd91f
# Recommended: GLib-2.88.3 (with GObject Introspection)
# Optional: GTK-Doc-1.36.1 , bash-completion , and help2man
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..                 \
      --prefix=/usr            \
      --buildtype=release      \
      -D bash_completion=false \
      -D man=false             &&

ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
