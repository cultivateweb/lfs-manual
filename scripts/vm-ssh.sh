#!/bin/bash
# Opens a shell in the builder VM, or runs a command there: scripts/vm-ssh.sh [command]
source "$(dirname "$0")/vm-common.sh"
vm_ssh "$@"
