# BLFS 13.1-systemd, Chapter 17. Networking Libraries: libnma-1.10.6 (page "libnma")
# main: https://download.gnome.org/sources/libnma/1.10/libnma-1.10.6.tar.xz  md5 71c7ce674fea1fae8f1368a7fcb6ff43
# Required: Gcr-3.41.2 , GTK-3.24.52 , ISO Codes-4.20.1 , and NetworkManager-1.58.1
# Recommended: GTK-4.22.4 and Vala-0.56.19
# Optional: mobile-broadband-provider-info
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release \
      -D gtk_doc=false    \
      -D libnma_gtk4=true \
      -D mobile_broadband_provider_info=false &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
