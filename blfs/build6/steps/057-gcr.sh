# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: Gcr-3.41.2 (page "gcr")
# main: https://download.gnome.org/sources/gcr/3.41/gcr-3.41.2.tar.xz  md5 40a754ba44d5e95e4d07656d6302900c
# Required: GLib-2.88.3 (GObject Introspection recommended), libgcrypt-1.12.2 , and p11-kit-0.26.5
# Recommended: GnuPG-2.5.21 , GTK-3.24.52 , libsecret-0.21.7 , libxslt-1.1.45 , and Vala-0.56.19
# Optional: Gi-DocGen-2026.1 and Valgrind-3.27.1
# --- block 0: skipped: only "for building without OpenSSH installed"; stage 1 installed OpenSSH ---
# --- block 1 ---
sed -i 's:"/desktop:"/org:' schema/*.xml &&

mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D gtk_doc=false    \
            -D ssh_agent=false  \
            ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: API documentation, needs Gi-DocGen ---
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
