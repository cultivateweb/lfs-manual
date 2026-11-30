#!/bin/bash
# Starts the builder VM in the background, with no window. It gets low priority,
# so whatever else you are doing on this computer stays responsive.
set -euo pipefail
source "$(dirname "$0")/vm-common.sh"
cd "$VM"
if [ -e builder.pid ] && kill -0 "$(cat builder.pid)" 2>/dev/null; then echo 'already running'; exit 0; fi
# Debian reads its first settings (cloud-init) from the third disk. A builder made of LFS has them
# already (builder-prep.py).
seed=()
[ "$BUILDER" = lfs ] || seed=(-drive file=seed.iso,if=virtio,format=raw,readonly=on)
nice -n 15 qemu-system-x86_64 \
  -name lfs-builder \
  -machine q35,accel=kvm -cpu "$VM_CPU_MODEL" -smp "$VM_CPUS" -m "$VM_MEM" \
  -drive file=builder.qcow2,if=virtio,format=qcow2,discard=unmap \
  -drive file=lfs.qcow2,if=virtio,format=qcow2,discard=unmap \
  "${seed[@]}" \
  -nic user,model=virtio-net-pci,hostfwd=tcp:127.0.0.1:$SSH_PORT-:22 \
  -display none -serial file:builder-console.log \
  -monitor unix:builder-monitor.sock,server,nowait \
  -daemonize -pidfile builder.pid
for _ in $(seq 1 60); do
  if vm_ssh true 2>/dev/null; then echo 'VM is up'; exit 0; fi
  sleep 5
done
echo 'VM did not answer over SSH'; exit 1
