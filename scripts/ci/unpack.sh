#!/bin/bash
# Unpacks into vm/ what scripts/ci/pack.sh packed. Usage: scripts/ci/unpack.sh <directory>
set -euo pipefail
vm="$(dirname "$0")/../../vm"
mkdir -p "$vm"
zstd -dc "$1/vm.tar.zst" | tar -C "$vm" -xf -
ls -lsh "$vm"
