# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: DConf-0.49.0 / DConf-Editor-49.0 (page "dconf")
# main: https://download.gnome.org/sources/dconf/0.49/dconf-0.49.0.tar.xz  md5 1a3ff8a464a4d9ebbaf112005bfed95a
# extra: https://download.gnome.org/sources/dconf-editor/49/dconf-editor-49.0.tar.xz  md5 a1fa0f26ceffdcdb84d16c1b079a65a7
# Required: dbus-1.16.2 , GLib-2.88.3 , GTK-3.24.52 (for the editor), libhandy-1.8.3 (for the editor), and libxml2-2.15.3 (for the editor)
# Recommended: libxslt-1.1.45 and Vala-0.56.19
# Optional: GTK-Doc-1.36.1 and bash-completion
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr            \
            --buildtype=release      \
            -D bash_completion=false \
            ..                       &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: the editor, optional ("optionally install the editor") ---
# --- block 3: skipped: installs the editor of block 2, which is not built ---
