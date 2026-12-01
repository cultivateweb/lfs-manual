#!/bin/bash
# Starts (or continues) the build, detached from this terminal: in tmux in the Debian builder VM, or
# as a background service (systemd-run) in an LFS system: the booted LFS for BUILD=blfs2 and later,
# and the builder made of LFS (BUILDER=lfs, vm-common.sh), which has no tmux.
# For BLFS: BUILD=blfs scripts/build-start.sh
# Watch it with: scripts/build-watch.sh  (tmux attach shows a blank screen: the driver writes only to log files)
set -euo pipefail
source "$(dirname "$0")/vm-common.sh"
if [ "$BUILD_HOST" = lfs ]; then
  if lfs_ssh "systemctl is-active --quiet $BUILD"; then echo 'build is already running'; exit 0; fi
  # The driver needs root: sudo, with the password of user lfs. If the kernel runs out of memory
  # and kills a compiler, the step fails and the driver says so (OOMPolicy=continue); by default
  # systemd would stop the whole service, driver and all, without a word in the logs.
  lfs_ssh "echo $LFS_PASSWORD | sudo -S -p '' systemd-run --unit=$BUILD --collect --quiet -p OOMPolicy=continue /bin/bash $BUILD_REMOTE/driver.sh"
  echo started
  exit 0
fi
if [ "$BUILDER" = lfs ]; then
  # Root logs in to this builder itself, so no sudo. OOMPolicy=continue: as above.
  if vm_ssh "systemctl is-active --quiet $BUILD"; then echo 'build is already running'; exit 0; fi
  vm_ssh "systemd-run --unit=$BUILD --collect --quiet -p OOMPolicy=continue /bin/bash $BUILD_REMOTE/driver.sh"
  echo started
  exit 0
fi
if vm_ssh "tmux has-session -t $BUILD 2>/dev/null"; then
  # The session stays after the driver ends, asleep, with its last words on the screen. If the driver
  # has ended (it leaves FAILED, FINISHED or STOPPED among its logs), a new session starts it again.
  vm_ssh "for f in FAILED FINISHED STOPPED; do [ -e $BUILD_REMOTE/logs/\$f ] && exit 0; done; exit 1" ||
    { echo 'build is already running'; exit 0; }
  vm_ssh "tmux kill-session -t $BUILD"
fi
vm_ssh "tmux new-session -d -s $BUILD 'bash $BUILD_REMOTE/driver.sh; echo; echo driver finished, exit \$?; tail -5 $BUILD_REMOTE/logs/progress.log; sleep 100000'"
echo started
