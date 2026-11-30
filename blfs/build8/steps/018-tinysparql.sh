# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: tinysparql-3.11.1 (page "tinysparql")
# main: https://download.gnome.org/sources/tinysparql/3.11/tinysparql-3.11.1.tar.xz  md5 aa793424c64c06b50248969f3e9d553d
# Required: json-glib-1.10.8 and Vala-0.56.19
# Recommended: GLib-2.88.3 (with GObject Introspection), ICU-78.3 , libsoup-3.6.6 , and localsearch-3.11.1 (runtime)
# Optional: asciidoc-10.2.1 (for the man pages), Avahi-0.9-rc5 , Graphviz-15.1.1 , PyGObject-3.56.3 , bash-completion , and libstemmer
# --- block 0: skipped: only when upgrading from a version known as Tracker; it was not installed before ---
# --- block 1 ---
sed -e "s/'generate'/&, '--no-namespace-dir'/"         \
    -e "/--output-dir/s/@OUTPUT@/&\/tinysparql-3.11.1/" \
    -i docs/reference/meson.build
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D man=false        \
            -D tests=false      \
            ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: man pages, need asciidoc, which is not installed ---
# --- block 4 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
