# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: Nautilus-50.2.2 (page "nautilus")
# main: https://download.gnome.org/sources/nautilus/50/nautilus-50.2.2.tar.xz  md5 b8a2330c5ac165178b4775e70435a473
# Required: blueprint-compiler-0.22.2 , gexiv2-0.16.2 , libglycin-gtk4 from glycin-2.1.5 , gnome-autoar-0.4.5 , gnome-desktop-44.5 , libadwaita-1.9.3 , libportal-0.9.1 , libseccomp-2.6.1 , and tinysparql-3.11.1
# Recommended: desktop-file-utils-0.28 , GLib-2.88.3 (with GObject Introspection), gst-plugins-base-1.28.6 , libcloudproviders-0.3.6 , and localsearch-3.11.1 (required at runtime) | Recommended (Runtime): adwaita-icon-theme-50.0 and Gvfs-1.60.2 (For hotplugging and device mounting to work)
# Optional (for generating documentation): Gi-DocGen-2026.1
# --- block 0: skipped: only "If you are upgrading from a previous version"; Nautilus was not installed before ---
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D selinux=disabled \
            ..                  &&

ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: API documentation, needs Gi-DocGen ---
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4: skipped: only for a DESTDIR install ---
