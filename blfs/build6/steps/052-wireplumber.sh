# BLFS 13.1-systemd, Chapter 42. Multimedia Libraries and Drivers: Wireplumber-0.5.15 (page "wireplumber")
# main: https://gitlab.freedesktop.org/pipewire/wireplumber/-/archive/0.5.15/wireplumber-0.5.15.tar.bz2  md5 dba978afa67ba317d99ef03285ad4733
# Required: GLib-2.88.3 , pipewire-1.6.8 , and Systemd-261.2 (runtime, rebuilt with Linux-PAM-1.7.2 )
# Recommended: Lua-5.4.8
# Optional: Doxygen-1.18.0 , lxml-6.1.1 , sphinx-9.1.0 , sphinx_rtd_theme-3.1.0 , and Breathe
# --- block 0 ---
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release -D system-lua=true .. &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
mv -v /usr/share/doc/wireplumber{,-0.5.15}
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
rm -vf /etc/xdg/autostart/pulseaudio.desktop         &&
rm -vf /etc/xdg/Xwayland-session.d/00-pulseaudio-x11 &&
sed -e '$a autospawn = no' -i /etc/pulse/client.conf
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
systemctl enable --global pipewire.socket       &&
systemctl enable --global pipewire-pulse.socket &&
systemctl enable --global wireplumber
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
