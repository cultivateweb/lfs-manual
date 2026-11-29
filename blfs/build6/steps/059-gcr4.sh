# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: Gcr-4.4.0.1 (page "gcr4")
# main: https://download.gnome.org/sources/gcr/4.4/gcr-4.4.0.1.tar.xz  md5 01da4445b5b16801c6dcc7d8945b4cc4
# Required: GLib-2.88.3 (GObject Introspection recommended), libgcrypt-1.12.2 , p11-kit-0.26.5
# Recommended: GnuPG-2.5.21 , GTK-4.22.4 , libsecret-0.21.7 , libxslt-1.1.45 , and Vala-0.56.19
# Optional: Gi-DocGen-2026.1 , GnuTLS-3.8.13 , OpenSSH-10.5p1 , and Valgrind-3.27.1
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D gtk_doc=false    \
            ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
