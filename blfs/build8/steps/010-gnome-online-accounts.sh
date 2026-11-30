# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-online-accounts-3.58.1 (page "gnome-online-accounts")
# main: https://download.gnome.org/sources/gnome-online-accounts/3.58/gnome-online-accounts-3.58.1.tar.xz  md5 9942aa191d657f7c39d3b5ec28b74f61
# Required: Gcr-4.4.0.1 , json-glib-1.10.8 , libadwaita-1.9.3 , librest-0.10.2 , and Vala-0.56.19
# Recommended: GLib-2.88.3 (with GObject Introspection)
# Optional: Gi-DocGen-2026.1 , keyutils-1.6.3 , MIT Kerberos V5-1.22.2 , and Valgrind-3.27.1
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup                                            \
      --prefix=/usr                                    \
      --buildtype=release                              \
      -D documentation=false                           \
      -D kerberos=false                                \
      -D google_client_secret=5ntt6GbbkjnTVXx-MSxbmx5e \
      -D google_client_id=595013732528-llk8trb03f0ldpqq6nprjp1s79596646.apps.googleusercontent.com \
      .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1: skipped: API documentation, needs Gi-DocGen ---
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
