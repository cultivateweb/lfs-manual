# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-keyring-50.0 (page "gnome-keyring")
# main: https://download.gnome.org/sources/gnome-keyring/50/gnome-keyring-50.0.tar.xz  md5 406fb764c664de580a091527af059750
# Required: dbus-1.16.2 and Gcr-3.41.2
# Recommended: Linux-PAM-1.7.2 , libxslt-1.1.45 , and OpenSSH-10.5p1
# Optional: libcap-ng
# --- block 0 ---
sed -i 's:"/desktop:"/org:' schema/*.xml &&

mkdir build-gkr &&
cd    build-gkr &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
