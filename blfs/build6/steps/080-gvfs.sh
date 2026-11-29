# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: Gvfs-1.60.2 (page "gvfs")
# main: https://download.gnome.org/sources/gvfs/1.60/gvfs-1.60.2.tar.xz  md5 467f7d017234e5aab24d8e0a4e09deff
# Required: dbus-1.16.2 , GLib-2.88.3 , Gcr-4.4.0.1 , libusb-1.0.30 , and libsecret-0.21.7
# Recommended: GTK-3.24.52 , libcdio-2.1.0 , libgudev-238 , libsoup-3.6.6 , Systemd-261.2 (runtime), and UDisks-2.11.2
# Optional: Apache-2.4.68 , Avahi-0.9-rc5 , BlueZ-5.87 , Fuse-3.18.2 , gnome-online-accounts-3.58.1 , GTK-Doc-1.36.1 , libarchive-3.8.9 , libgcrypt-1.12.2 , libxml2-2.15.3 , libxslt-1.1.45 , OpenSSH-10.5p1 , Samba-4.24.6 , gnome-desktop-testing (for tests), libbluray , libgdata , libgphoto2 , libimobi
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup               \
      --prefix=/usr       \
      --buildtype=release \
      -D onedrive=false   \
      -D fuse=false       \
      -D gphoto2=false    \
      -D afc=false        \
      -D bluray=false     \
      -D nfs=false        \
      -D mtp=false        \
      -D smb=false        \
      -D dnssd=false      \
      -D goa=false        \
      ..                  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: only for a DESTDIR install ---
