#!/bin/bash
# Logs in to the running LFS system over SSH as user lfs, or runs a command there:
#   scripts/lfs-ssh.sh [command]
# Start the system first with scripts/run-lfs.sh. Root rights inside: sudo, password lfs.
source "$(dirname "$0")/vm-common.sh"
lfs_ssh "$@"
