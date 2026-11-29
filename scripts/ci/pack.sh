#!/bin/bash
# Packs the virtual machine files (vm/) into one archive for the next job.
# The disks are mostly holes: --sparse leaves them out, and zstd squeezes the rest.
# The archive also holds the machines' SSH keys. They open only these throwaway machines.
# Usage: scripts/ci/pack.sh <directory for vm.tar.zst>
set -euo pipefail
out=$1
mkdir -p "$out"
tar -C "$(dirname "$0")/../../vm" --sparse --exclude='*.pid' --exclude='*.sock' -cf - . |
  zstd -T0 -3 -q -o "$out/vm.tar.zst"
ls -lh "$out"
