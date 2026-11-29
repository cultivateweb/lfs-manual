# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: VTE-0.84.1 (page "vte")
# main: https://gitlab.gnome.org/GNOME/vte/-/archive/0.84.1/vte-0.84.1.tar.gz  md5 9733f0218f72051999e42725fe5fbaa8
# Required: libxml2-2.15.3
# Recommended: Fast_float-8.2.10 , fmt-12.2.0 , ICU-78.3 , GnuTLS-3.8.13 , GLib-2.88.3 (with GObject Introspection), GTK-3.24.52 , GTK-4.22.4 (at least one GTK version is required), simdutf-9.0.0 , and Vala-0.56.19
# Optional: Gi-DocGen-2026.1 , both git-2.55.0 and make-ca-1.16.1 (for downloading copies of fast_float, fmt, and simdutf if these recommended dependencies are not installed)
# --- block 0 (changed: adds -D gtk4=false; the book: "Add this switch if you do not want to build the GTK-4 version of VTE") ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release -D gtk4=false .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2 ---
ninja install &&
rm -v /etc/profile.d/vte.*
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
