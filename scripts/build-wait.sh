#!/bin/bash
# Waits until the build fails, finishes, stops (build/driver.sh, STOP), or reaches the given step.
# Usage: scripts/build-wait.sh [step-name, for example 043-ch7-backup]
source "$(dirname "$0")/vm-common.sh"
target=${1:-}
misses=0
while :; do
  # In an LFS system (the booted LFS, or the builder made of LFS) the driver is the service $BUILD:
  # if it is gone without a word, say so.
  died=true
  { [ "$BUILD_HOST" = lfs ] || [ "$BUILDER" = lfs ]; } && died="systemctl is-active --quiet $BUILD || { [ -e \$B/logs/FINISHED ] || [ -e \$B/logs/FAILED ] || [ -e \$B/logs/STOPPED ] || echo DIED; }"
  if r=$(build_ssh "B=$BUILD_REMOTE; [ -e \$B/logs/FAILED ] && echo FAILED; [ -e \$B/logs/FINISHED ] && echo FINISHED; [ -e \$B/logs/STOPPED ] && echo STOPPED; [ -n '$target' ] && [ -e \$B/state/$target ] && echo REACHED; $died; true" 2>/dev/null); then
    misses=0
    if [ -n "$r" ]; then echo "$r"; "$(dirname "$0")/build-status.sh" 4; exit 0; fi
  else
    misses=$((misses + 1))
    if [ "$misses" -ge 20 ]; then echo 'VM does not answer'; exit 2; fi
  fi
  sleep 60
done
