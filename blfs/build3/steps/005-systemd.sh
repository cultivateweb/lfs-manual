# BLFS 13.1-systemd, Chapter 12. System Utilities: Systemd-261.2 (page "systemd")
# main: https://github.com/systemd/systemd/archive/v261.2/systemd-261.2.tar.gz  md5 e3f04ccc83a28ec5e80c5432bb8329f5
# Recommended: Linux-PAM-1.7.2 and Polkit-127 (runtime)
# Optional: btrfs-progs-7.1 , cURL-8.21.0 , cryptsetup-2.8.7 , git-2.55.0 , iptables-1.8.13 , libarchive-3.8.9 , libidn2-2.3.8 , libpwquality-1.4.5 , libseccomp-2.6.1 , libxkbcommon-1.13.2 , make-ca-1.16.1 , p11-kit-0.26.5 , qemu-11.1.1 , libqrencode-4.1.1 , rsync-3.5.0 , sphinx-9.1.0 , Valgrind-3.27.
# --- block 0: skipped: for a previous version of systemd; LFS installed this same version, 261.2 ---
# --- block 1 ---
sed -i -e 's/GROUP="render"/GROUP="video"/' \
       -e 's/GROUP="sgx", //' rules.d/50-udev-default.rules.in
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
mkdir build &&
cd    build &&

meson setup ..                 \
      --prefix=/usr            \
      --buildtype=release      \
      -D default-dnssec=no     \
      -D firstboot=false       \
      -D install-tests=false   \
      -D ldconfig=false        \
      -D man=auto              \
      -D sysusers=false        \
      -D rpmmacrosdir=no       \
      -D homed=disabled        \
      -D mode=release          \
      -D pam=enabled           \
      -D pamconfdir=/etc/pam.d \
      -D dev-kvm-mode=0660     \
      -D nobody-group=nogroup  \
      -D sysupdate=disabled    \
      -D ukify=disabled        \
      -D docdir=/usr/share/doc/systemd-261.2 &&

ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
grep 'pam_systemd' /etc/pam.d/system-session ||
cat >> /etc/pam.d/system-session << "EOF"
# Begin Systemd addition

session  required    pam_loginuid.so
session  optional    pam_systemd.so

# End Systemd addition
EOF

cat > /etc/pam.d/systemd-user << "EOF"
# Begin /etc/pam.d/systemd-user

account  required    pam_access.so
account  include     system-account

session  required    pam_env.so
session  required    pam_limits.so
session  required    pam_loginuid.so
session  optional    pam_keyinit.so force revoke
session  optional    pam_systemd.so

auth     required    pam_deny.so
password required    pam_deny.so

# End /etc/pam.d/systemd-user
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5 ---
systemctl daemon-reexec
rc=$?; [ $rc -eq 0 ] || { echo "block 5 failed: exit $rc"; exit $rc; }
# --- block 6 ---
install -vdm755 /etc/systemd/user-environment-generators &&
cat > /etc/systemd/user-environment-generators/50-profile.sh << "EOF" &&
#!/usr/bin/env -S -i /usr/bin/bash
# SPDX-License-Identifier: MIT

. /etc/profile

# Systemd should have already set a better value for them.
unset XDG_RUNTIME_DIR
for i in $(locale); do
  unset ${i%=*}
done

# Some shell magic that we don't want to expose.
unset SHLVL

# Systemd does not want to pass functions to the environment
for i in $(declare -pF | awk '{print $3}'); do
  unset -f $i
done

python3 << _EOF
import os
for var in os.environ:
  # Simply unsetting them in shell does not work.
  if var in ['LC_CTYPE', '_']:
    continue

  print(var + '=' + os.environ[var])
_EOF
EOF

chmod -v 755 /etc/systemd/user-environment-generators/50-profile.sh
rc=$?; [ $rc -eq 0 ] || { echo "block 6 failed: exit $rc"; exit $rc; }
# --- block 7: skipped: only after /etc/profile.d was changed while a desktop runs ---
