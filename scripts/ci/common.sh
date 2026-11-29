# Helpers for the scripts in scripts/ci/. Source this file after scripts/vm-common.sh.

# Waits for the chosen BUILD, takes its logs, and stops the script unless the build finished.
wait_build() {
  local out
  out=$(scripts/build-wait.sh)
  echo "$out"
  scripts/build-logs.sh
  case "$out" in FINISHED*) ;; *) echo "BUILD=$BUILD did not finish"; exit 1 ;; esac
}
# Powers a VM off and waits until its QEMU is gone: power_off <pid file> <command...>
power_off() {
  local pid
  pid=$(cat "$1")
  shift
  "$@" || true
  if ! timeout 300 tail --pid="$pid" -f /dev/null; then
    # README, «Сбои»: now and then the shutdown hangs. The data is on the disk by then: the
    # kernel writes it out within half a minute. Stop the machine.
    echo 'the machine did not power off in 5 minutes: stopping it'
    kill "$pid" || true
    timeout 60 tail --pid="$pid" -f /dev/null || kill -9 "$pid" || true
  fi
}
