#!/bin/bash
# After LFS, on a GitHub machine: the boot test of LFS as the book leaves it, BLFS stage 1 in the
# builder VM and its boot test, BLFS stage 2 inside LFS itself and the full boot test.
set -euo pipefail
cd "$(dirname "$0")/../.."
source scripts/vm-common.sh

# Waits for the chosen BUILD, takes its logs, and stops the script unless the build finished.
wait_build() {
  local out
  out=$(scripts/build-wait.sh)
  echo "$out"
  scripts/build-logs.sh
  case "$out" in FINISHED*) ;; *) echo "BUILD=$BUILD did not finish"; exit 1 ;; esac
}
# Powers a VM off and waits until its QEMU is gone: power_off <pid file> <command...>
power_off() {
  local pid
  pid=$(cat "$1")
  shift
  "$@" || true
  timeout 300 tail --pid="$pid" -f /dev/null
}

python3 -I scripts/lfs-boot-test.py

export BUILD=blfs
scripts/vm-start.sh
scripts/build-push.sh
scripts/build-start.sh
wait_build
power_off "$VM/builder.pid" vm_ssh poweroff
python3 -I scripts/lfs-boot-test.py --blfs

export BUILD=blfs2
scripts/lfs-start.sh
scripts/build-push.sh
scripts/build-start.sh
wait_build
power_off "$VM/lfs.pid" lfs_ssh "echo $LFS_PASSWORD | sudo -S -p '' poweroff"
python3 -I scripts/lfs-boot-test.py --fw
