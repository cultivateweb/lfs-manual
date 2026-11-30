#!/bin/bash
# Creates the builder VM's files inside vm/: the builder's disk, the empty disk for LFS, SSH keys.
# The builder is Debian 13 or, with BUILDER=lfs, a copy of a finished LFS disk (vm-common.sh):
#   BUILDER=lfs BUILDER_DISK=<lfs disk.qcow2> scripts/vm-create.sh
# Nothing outside this project folder is touched and no root rights are needed.
set -euo pipefail
source "$(dirname "$0")/vm-common.sh"
if [ "$BUILDER" = lfs ]; then
  [ -n "${BUILDER_DISK:-}" ] && [ -f "$BUILDER_DISK" ] ||
    { echo 'BUILDER=lfs needs BUILDER_DISK: a disk of LFS with BLFS stage 1, such as lfs-disk of a GitHub run'; exit 1; }
  BUILDER_DISK=$(realpath "$BUILDER_DISK")
fi
mkdir -p "$VM"
cd "$VM"
mkdir -p ssh
[ -e ssh/id_ed25519 ] || ssh-keygen -q -t ed25519 -N '' -C lfs-builder -f ssh/id_ed25519
# The key for logging in to the finished system as user lfs (BLFS stage 1).
[ -e ssh/lfs_ed25519 ] || ssh-keygen -q -t ed25519 -N '' -C lfs-user -f ssh/lfs_ed25519
[ -e lfs.qcow2 ] || qemu-img create -q -f qcow2 lfs.qcow2 40G

if [ "$BUILDER" = lfs ]; then
  if [ ! -e builder.qcow2 ]; then
    cp --sparse=always "$BUILDER_DISK" builder.qcow2.part
    # Root logs in over SSH with the builder's key, as on Debian; user lfs goes, because the book
    # makes its own; 8 GB of swap, as on Debian (see the cloud-init settings below).
    python3 -I "$ROOT/scripts/builder-prep.py" builder.qcow2.part
    mv builder.qcow2.part builder.qcow2
  fi
  ls -lh "$VM"
  exit 0
fi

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
mkdir -p seed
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
