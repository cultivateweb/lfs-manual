#!/bin/bash
# After stage 3, on a GitHub machine: BLFS stage 4 (git, Rust) and stage 5 (the Xfce desktop) inside
# LFS itself, and the boot test of stage 5; then stage 6 (thunar-volman) and its boot test, which
# plugs a USB stick into the machine. The same order as at home (README, «BLFS, этап 4» … «этап 6»).
set -euo pipefail
cd "$(dirname "$0")/../.."
source scripts/vm-common.sh
source scripts/ci/common.sh

scripts/lfs-start.sh
for BUILD in blfs4 blfs5; do
  export BUILD
  scripts/build-push.sh
  scripts/build-start.sh
  wait_build
done
power_off "$VM/lfs.pid" lfs_ssh "echo $LFS_PASSWORD | sudo -S -p '' poweroff"
python3 -I scripts/lfs-boot-test.py --xfce

export BUILD=blfs6
scripts/lfs-start.sh
scripts/build-push.sh
scripts/build-start.sh
wait_build
power_off "$VM/lfs.pid" lfs_ssh "echo $LFS_PASSWORD | sudo -S -p '' poweroff"
python3 -I scripts/lfs-boot-test.py --volman
