# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: libsecret-0.21.7 (page "libsecret")
# main: https://download.gnome.org/sources/libsecret/0.21/libsecret-0.21.7.tar.xz  md5 7a938a802a3c17df441fbd0358866e99
# Required: GLib-2.88.3 (GObject Introspection recommended) | Required Runtime Dependency: gnome-keyring-50.0
# Recommended: libgcrypt-1.12.2 (or GnuTLS-3.8.13 , for cryptography), and Vala-0.56.19
# Optional: Gi-DocGen-2026.1 and docbook-xml-4.5 , docbook-xsl-nons-1.79.2 , libxslt-1.1.45 (to build manual pages), Valgrind-3.27.1 (can be used in tests), and tpm2-tss (for TPM support) | Optional (Required for the test suite): D-Bus Python-1.4.0 , Gjs-1.88.1 , and PyGObject-3.56.3
# --- block 0 ---
mkdir bld &&
cd    bld &&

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
