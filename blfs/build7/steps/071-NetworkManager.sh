# BLFS 13.1-systemd, Chapter 16. Networking Utilities: NetworkManager-1.58.1 (page "NetworkManager")
# main: https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/releases/1.58.1/downloads/NetworkManager-1.58.1.tar.xz  md5 7b06b1dd7b56adffc1dbbf3d04bedf8e
# Required: libndp-1.9
# Recommended: cURL-8.21.0 , GLib-2.88.3 (with GObject Introspection), iptables-1.8.13 , libpsl-0.23.3 , newt-0.52.25 (for nmtui ), nss-3.126 , Polkit-127 (runtime), PyGObject-3.56.3 , Systemd-261.2 , Vala-0.56.19 , and wpa_supplicant-2.12 (runtime, built with D-Bus support)
# Optional: BlueZ-5.87 , D-Bus Python-1.4.0 (for the test suite), GnuTLS-3.8.13 (can be used instead of nss-3.126 ), GTK-Doc-1.36.1 , jansson-2.15.1 , libnvme-1.16.2 , LLVM-22.1.8 (with Clang and the BPF target), ModemManager-1.24.2 , UPower-1.91.3 , Valgrind-3.27.1 , dnsmasq , firewalld , libaudit , 
# --- block 0 ---
grep -rl '^#!.*python$' | xargs sed -i '1s/python/&3/'
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup ..                    \
      --prefix=/usr               \
      --buildtype=release         \
      -D libaudit=no              \
      -D nmtui=true               \
      -D ovs=false                \
      -D ppp=false                \
      -D nbft=false               \
      -D selinux=false            \
      -D qt=false                 \
      -D session_tracking=systemd \
      -D nm_cloud_setup=false     \
      -D clat=false               \
      -D modem_manager=false      &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja install &&
rm -rf /usr/share/doc/NetworkManager-1.58.1 &&
mv -v /usr/share/doc/NetworkManager{,-1.58.1}
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3: skipped: pregenerated man pages, optional ("you can install") ---
# --- block 4: skipped: pregenerated HTML documentation, optional ("can also be installed") ---
# --- block 5 ---
cat >> /etc/NetworkManager/NetworkManager.conf << "EOF"
[main]
plugins=keyfile
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 5 failed: exit $rc"; exit $rc; }
# --- block 6 ---
cat > /etc/NetworkManager/conf.d/polkit.conf << "EOF"
[main]
auth-polkit=true
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 6 failed: exit $rc"; exit $rc; }
# --- block 7: skipped: optional: "To prevent NetworkManager from updating the /etc/resolv.conf file" ---
# --- block 8 (changed: the normal user lfs: "To allow regular users to configure network connections, you should add them to the netdev group") ---
groupadd -fg 86 netdev &&
/usr/sbin/usermod -a -G netdev lfs

cat > /usr/share/polkit-1/rules.d/org.freedesktop.NetworkManager.rules << "EOF"
polkit.addRule(function(action, subject) {
    if (action.id.indexOf("org.freedesktop.NetworkManager.") == 0 && subject.isInGroup("netdev")) {
        return polkit.Result.YES;
    }
});
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 8 failed: exit $rc"; exit $rc; }
# --- block 9 ---
# The book, just before this block: "If using Network Manager to manage an interface, any previous
# configuration for that interface should be removed". LFS 9.2.1 made it for systemd-networkd
# (build/steps/124-ch9-network.sh).
rm -fv /etc/systemd/network/10-eth-dhcp.network
# LFS 9.2.1: "If you will not use systemd-networkd for network configuration", disable this service.
# Waiting for the network is NetworkManager-wait-online's job now: "systemctl enable NetworkManager"
# below enables it too (its unit says "Also=NetworkManager-wait-online.service").
systemctl disable systemd-networkd-wait-online
systemctl enable NetworkManager
rc=$?; [ $rc -eq 0 ] || { echo "block 9 failed: exit $rc"; exit $rc; }
# --- block 10: skipped: optional: NetworkManager-wait-online holds back services that need the network until there is a connection, as systemd-networkd-wait-online did before (README, step 124) ---
