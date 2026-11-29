#!/bin/bash
# Creates the builder VM's files inside vm/: Debian base image, two virtual disks, SSH keys.
# Nothing outside this project folder is touched and no root rights are needed.
set -euo pipefail
source "$(dirname "$0")/vm-common.sh"
mkdir -p "$VM"
cd "$VM"
BASE=debian-13-genericcloud-amd64.qcow2
URL=https://cloud.debian.org/images/cloud/trixie/latest
if [ ! -e "$BASE" ]; then
  curl -fsSL -o "$BASE.part" "$URL/$BASE"
  curl -fsSL -o SHA512SUMS "$URL/SHA512SUMS"
  want=$(awk -v f="$BASE" '$2 == f {print $1}' SHA512SUMS)
  got=$(sha512sum "$BASE.part" | cut -d' ' -f1)
  [ -n "$want" ] && [ "$want" = "$got" ] || { echo "checksum mismatch for $BASE"; exit 1; }
  mv "$BASE.part" "$BASE"
fi
[ -e builder.qcow2 ] || qemu-img create -q -f qcow2 -F qcow2 -b "$BASE" builder.qcow2 40G
[ -e lfs.qcow2 ] || qemu-img create -q -f qcow2 lfs.qcow2 40G
mkdir -p ssh seed
[ -e ssh/id_ed25519 ] || ssh-keygen -q -t ed25519 -N '' -C lfs-builder -f ssh/id_ed25519
# The key for logging in to the finished system as user lfs (BLFS stage 1).
[ -e ssh/lfs_ed25519 ] || ssh-keygen -q -t ed25519 -N '' -C lfs-user -f ssh/lfs_ed25519
cat > seed/meta-data <<META
instance-id: lfs-builder-1
local-hostname: lfs
META
cat > seed/user-data <<USER
#cloud-config
hostname: lfs
manage_etc_hosts: true
disable_root: false
ssh_pwauth: false
users:
  - name: root
    ssh_authorized_keys:
      - $(cat ssh/id_ed25519.pub)
package_update: true
package_upgrade: false
packages:
  - build-essential
  - bison
  - fdisk
  - file
  - gawk
  - m4
  - patch
  - perl
  - python3
  - texinfo
  - tmux
  - wget
  - xz-utils
  - zstd
runcmd:
  - systemctl disable --now apt-daily.timer apt-daily-upgrade.timer unattended-upgrades.service || true
  - fallocate -l 8G /swapfile && chmod 600 /swapfile && mkswap /swapfile && swapon /swapfile
  - echo '/swapfile none swap sw 0 0' >> /etc/fstab
USER
genisoimage -quiet -output seed.iso -volid cidata -joliet -rock seed/user-data seed/meta-data
ls -lh "$VM"
