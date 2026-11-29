#!/bin/bash
# After BLFS stages 1 and 2, on a GitHub machine: BLFS stage 3, graphics, inside LFS itself, then
# the boot test with the book's test of Xorg (startx as user lfs, on the screen of the VM).
set -euo pipefail
cd "$(dirname "$0")/../.."
source scripts/vm-common.sh
source scripts/ci/common.sh

export BUILD=blfs3
scripts/lfs-start.sh
scripts/build-push.sh
scripts/build-start.sh
wait_build
power_off "$VM/lfs.pid" lfs_ssh "echo $LFS_PASSWORD | sudo -S -p '' poweroff"
python3 -I scripts/lfs-boot-test.py --x
