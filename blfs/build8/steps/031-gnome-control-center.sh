# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: gnome-control-center-50.4 (page "gnome-control-center")
# main: https://download.gnome.org/sources/gnome-control-center/50/gnome-control-center-50.4.tar.xz  md5 47918b0fd914e9d90b34f1e3ab783962
# Required: AccountsService-26.27.3 , blueprint-compiler-0.22.2 , colord-gtk-0.3.1 , Cups-2.4.19 , gnome-bluetooth-47.2 , gnome-online-accounts-3.58.1 , gnome-settings-daemon-50.1 , gsound-1.0.3 , libadwaita-1.9.3 , libgtop-2.41.3 , libnma-1.10.6 , libpwquality-1.4.5 , MIT Kerberos V5-1.22.2 , ModemMa
# Recommended: bolt-0.9.11 (runtime) and ibus-1.5.34
# Optional: Xvfb (from Xorg-Server-21.1.24 or Xwayland-24.1.13 ) and dbusmock-0.38.1 (both for tests) | Optional Runtime Dependencies: cups-pk-helper-0.2.7 (Printers panel), gnome-color-manager-3.36.2 (Color panel), gnome-shell-50.4 (Applications panel), and sound-theme-freedesktop-0.8 (Additional Sou
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
