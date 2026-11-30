# BLFS 13.1-systemd, Chapter 26. Display Managers: GDM-50.2 (page "gdm")
# main: https://download.gnome.org/sources/gdm/50/gdm-50.2.tar.xz  md5 b6cc3ad55bf918bc3c32e647ce35a531
# Required: AccountsService-26.27.3 , DConf-0.49.0 , libcanberra-0.30 (built after GTK-3.24.52 ), and Linux-PAM-1.7.2 | Runtime Dependencies: gnome-session-50.1 , gnome-shell-50.4 , and Systemd-261.2
# Optional: keyutils-1.6.3 and check (for testing)
# --- block 0 ---
groupadd -g 21 gdm
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup ..             \
      --prefix=/usr        \
      --buildtype=release  \
      -D gdm-xsession=true \
      -D run-dir=/run/gdm  &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
ln -s /dev/null /etc/udev/rules.d/61-gdm.rules
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
systemctl enable gdm
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5: skipped: the book's command runs as the user gdm, which the book no longer creates: GDM 50 runs its login screen as "dynamic users created with userdb" (its page), so the command would fail. And it is not needed here: GNOME's power plugin does not suspend a virtual machine ("don't do any power saving if we're a VM", gnome-settings-daemon-50.1, plugins/power/gsd-power-manager.c); МОЛЧАНИЕ-КНИГИ.md ---
