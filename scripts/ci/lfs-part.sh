#!/bin/bash
# One part of the LFS build on a GitHub machine, where a job may run at most 6 hours:
#   - start the builder VM and continue the build from the first unfinished step;
#   - after STOP_AFTER_MIN minutes, ask the driver to stop before its next step;
#   - if a step still runs after HARD_STOP_MIN minutes, stop in the middle of it. The next part
#     then runs that step again from the start.
# Writes state=finished, stopped or failed to $GITHUB_OUTPUT.
set -uo pipefail
cd "$(dirname "$0")/../.."
source scripts/vm-common.sh
source scripts/ci/common.sh
STOP_AFTER_MIN=${STOP_AFTER_MIN:-240}
# The longest step (Glibc with its tests) takes about an hour here, so wait up to 70 more minutes.
HARD_STOP_MIN=${HARD_STOP_MIN:-$(( STOP_AFTER_MIN + 70 < 310 ? STOP_AFTER_MIN + 70 : 310 ))}
t0=$(date +%s)
minutes() { echo $(( ($(date +%s) - t0) / 60 )); }

set -e
scripts/vm-start.sh
# On the first start cloud-init is still installing the build tools (on Debian; a builder made of
# LFS has them).
[ "$BUILDER" = lfs ] || vm_ssh 'cloud-init status --wait >/dev/null; cloud-init status'
scripts/build-push.sh
scripts/build-start.sh
set +e

asked=no misses=0 polls=0 state= again=' '
while [ -z "$state" ]; do
  sleep 60
  polls=$((polls + 1))
  if ! r=$(vm_ssh 'L=/opt/lfs-build/logs; for f in FAILED FINISHED STOPPED; do [ -e $L/$f ] && echo $f; done; true'); then
    misses=$((misses + 1))
    if [ $misses -ge 20 ]; then echo 'the VM does not answer'; state=failed; fi
    continue
  fi
  misses=0
  case "$r" in
    *FAILED*)
      # a step that fails for the first time runs once more (retry_step, scripts/ci/common.sh)
      step=$(vm_ssh 'cat /opt/lfs-build/logs/FAILED')
      if [ -n "$step" ] && [[ "$again" != *" $step "* ]]; then
        again+="$step "
        retry_step "$step"
        # the driver clears STOP when it starts: ask again, if it was asked
        [ $asked = no ] || vm_ssh 'touch /opt/lfs-build/STOP'
        continue
      fi
      state=failed; break ;;
    *FINISHED*) state=finished; break ;;
    *STOPPED*) state=stopped; break ;;
  esac
  [ $((polls % 10)) -ne 0 ] || echo "$(minutes) min: $(vm_ssh 'tail -1 /opt/lfs-build/logs/progress.log')"
  if [ $asked = no ] && [ "$(minutes)" -ge "$STOP_AFTER_MIN" ]; then
    vm_ssh 'touch /opt/lfs-build/STOP' && asked=yes && echo "$(minutes) min: asked the driver to stop before its next step"
  fi
  if [ "$(minutes)" -ge "$HARD_STOP_MIN" ]; then
    echo "$(minutes) min: the step still runs, stopping in the middle of it"
    state=stopped
  fi
done

scripts/build-status.sh 6
scripts/build-logs.sh
pid=$(cat "$VM/builder.pid")
vm_ssh poweroff
timeout 300 tail --pid="$pid" -f /dev/null || { echo 'the VM did not power off'; exit 1; }
echo "state=$state after $(minutes) min"
[ -z "${GITHUB_OUTPUT:-}" ] || echo "state=$state" >> "$GITHUB_OUTPUT"
