# Helpers for the scripts in scripts/ci/. Source this file after scripts/vm-common.sh.

# Waits for the chosen BUILD, takes its logs, and stops the script unless the build finished.
# A failed download step is started again, at most twice, after 2 and then 5 minutes: now and then
# a server does not answer, or answers a GitHub machine with a page instead of the file (README,
# «Сбои»), and the step keeps the files it already has. At home such a step is simply started
# again by hand.
wait_build() {
  local out tries=0
  while :; do
    out=$(scripts/build-wait.sh)
    echo "$out"
    case "$out" in
      *'FAILED: 001-sources'*)
        if [ "$tries" -lt 2 ]; then
          tries=$((tries + 1))
          echo "the downloads failed: once more in $((tries == 1 ? 2 : 5)) minutes ($tries of 2)"
          sleep $((tries == 1 ? 120 : 300))
          scripts/build-start.sh
          continue
        fi ;;
    esac
    break
  done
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
