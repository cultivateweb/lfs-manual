#!/bin/bash
# Copies the generated build plan to where it runs: the builder VM (BUILD=lfs, BUILD=blfs) or the
# booted LFS system (BUILD=blfs2; start it first with scripts/lfs-start.sh).
set -euo pipefail
source "$(dirname "$0")/vm-common.sh"
parts=(-C "$BUILD_LOCAL" .)
[ -z "$BUILD_DRIVER" ] || parts=(-C "$BUILD_DRIVER" . "${parts[@]}")
# BLFS stage 1 gives user lfs the public half of vm/ssh/lfs_ed25519 (made by vm-create.sh).
if [ "$BUILD" = blfs ]; then
  key=$(mktemp -d)
  trap 'rm -rf "$key"' EXIT
  cp "$VM/ssh/lfs_ed25519.pub" "$key/authorized_keys"
  parts+=(-C "$key" authorized_keys)
fi
if [ "$BUILD_HOST" = lfs ]; then
  # Into the home of user lfs; build-start.sh then runs the driver as root.
  # The old steps go first: a step that was renumbered must not stay behind under its old name.
  tar -cf - "${parts[@]}" | lfs_ssh "B=$BUILD_REMOTE; "'mkdir -p $B && rm -rf $B/steps && tar -C $B -xf - --no-same-owner'
else
  tar -cf - "${parts[@]}" | vm_ssh "B=$BUILD_REMOTE; "'mkdir -p $B && rm -rf $B/steps && tar -C $B -xf - --no-same-owner && chmod -R a+rX $B && chmod 700 $B/logs $B/state 2>/dev/null; true'
fi
