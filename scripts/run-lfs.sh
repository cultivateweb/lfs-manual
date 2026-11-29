#!/bin/bash
# Boots the finished Linux From Scratch system in a window.
# Log in as root, password: lfs. To finish, type: poweroff
# Graphics (BLFS stage 3): log in as lfs, password lfs, and type startx; "exit" in the big
# xterm on the left ends it.
# While it runs, you can also log in from a terminal of this laptop: scripts/lfs-ssh.sh
set -euo pipefail
source "$(dirname "$0")/vm-common.sh"
cd "$VM"
if [ -e builder.pid ] && kill -0 "$(cat builder.pid)" 2>/dev/null; then
  echo 'The builder VM is still using this disk. Stop it first: scripts/vm-ssh.sh poweroff'
  exit 1
fi
# The mouse is a USB tablet: under X the pointer simply follows the laptop's pointer, there is no
# need to catch it in the window (Ctrl+Alt+G lets it go).
exec qemu-system-x86_64 \
  -name 'Linux From Scratch' \
  -machine q35,accel=kvm -cpu "$VM_CPU_MODEL" -smp 4 -m 4G \
  -drive file=lfs.qcow2,if=virtio,format=qcow2,discard=unmap \
  -nic user,model=virtio-net-pci,hostfwd=tcp:127.0.0.1:$LFS_SSH_PORT-:22 \
  -device qemu-xhci -device usb-tablet \
  -display gtk
