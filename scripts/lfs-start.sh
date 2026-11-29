#!/bin/bash
# Starts the finished LFS system in the background, with no window and with VM_CPUS cores (12 by
# default, see vm-common.sh), so that
# BLFS can be built inside it (BUILD=blfs2). Log in: scripts/lfs-ssh.sh
# Stop it: scripts/lfs-ssh.sh "echo lfs | sudo -S -p '' poweroff" (lfs is the sudo password)
set -euo pipefail
source "$(dirname "$0")/vm-common.sh"
cd "$VM"
if [ -e lfs.pid ] && kill -0 "$(cat lfs.pid)" 2>/dev/null; then echo 'already running'; exit 0; fi
# QEMU refuses to start if another machine (the builder, the window) already uses the disk.
nice -n 15 qemu-system-x86_64 \
  -name lfs \
  -machine q35,accel=kvm -cpu "$VM_CPU_MODEL" -smp "$VM_CPUS" -m "$VM_MEM" \
  -drive file=lfs.qcow2,if=virtio,format=qcow2,discard=unmap \
  -nic user,model=virtio-net-pci,hostfwd=tcp:127.0.0.1:$LFS_SSH_PORT-:22 \
  -display none -serial file:lfs-console.log \
  -monitor unix:lfs-monitor.sock,server,nowait \
  -daemonize -pidfile lfs.pid
for _ in $(seq 1 60); do
  if lfs_ssh true 2>/dev/null; then echo 'LFS is up'; exit 0; fi
  sleep 2
done
echo 'LFS did not answer over SSH'; exit 1
