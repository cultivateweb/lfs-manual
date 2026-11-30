#!/bin/bash
# Makes a GitHub machine ready for the build: KVM open to every user (the way GitHub suggests),
# QEMU with the firmware of its virtual PC (seabios, ipxe-qemu) and the tools the scripts use
# (mke2fs of e2fsprogs makes the USB stick of the stage 6 test).
set -euo pipefail
echo 'KERNEL=="kvm", GROUP="kvm", MODE="0666", OPTIONS+="static_node=kvm"' |
  sudo tee /etc/udev/rules.d/99-kvm4all.rules >/dev/null
sudo udevadm control --reload-rules
sudo udevadm trigger --name-match=kvm
sudo apt-get update -q
sudo apt-get install -yq --no-install-recommends qemu-system-x86 qemu-utils seabios ipxe-qemu genisoimage zstd e2fsprogs
ls -l /dev/kvm
grep -m1 'model name' /proc/cpuinfo  # this machine's processor: each job may get another one
nproc
free -h
df -h .
