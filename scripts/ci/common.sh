# Helpers for the scripts in scripts/ci/. Source this file after scripts/vm-common.sh.

# Starts a failed step once more, from its start: now and then a step fails by chance, as the
# parallel install of libcanberra did (README, «Сбои»). The driver writes the step's log anew, so the
# log of the failed try is kept first, as <step>.first-try.log, and the job's page shows a warning.
# A step that fails twice stops the build. At home such a step is simply started again by hand.
retry_step() {
  scripts/build-logs.sh >/dev/null
  mv "$BUILD_LOGS/$1.log" "$BUILD_LOGS/$1.first-try.log"
  echo "step $1 failed: once more, from its start (the log of this try: $BUILD_LOGS/$1.first-try.log)"
  [ -z "${GITHUB_ACTIONS:-}" ] ||
    echo "::warning title=Шаг повторён::BUILD=$BUILD: шаг $1 упал и запущен ещё раз. Журнал первой попытки — $1.first-try.log"
  start_again
}
# Starts the build again after a failure and waits until the driver has cleared its old FAILED mark:
# scripts/build-wait.sh, which looks at once, would take that mark for the end of the new run.
start_again() {
  scripts/build-start.sh
  for _ in $(seq 60); do
    build_ssh "[ ! -e $BUILD_REMOTE/logs/FAILED ]" && return 0
    sleep 1
  done
  echo 'the old FAILED mark is still there after a minute'
}
# Waits for the chosen BUILD, takes its logs, and stops the script unless the build finished.
# A failed download step is started again, at most twice, after 2 and then 5 minutes: now and then
# a server does not answer, or answers a GitHub machine with a page instead of the file (README,
# «Сбои»), and the step keeps the files it already has. Any other failed step: once (retry_step).
wait_build() {
  local out step tries=0 again=' '
  while :; do
    out=$(scripts/build-wait.sh)
    echo "$out"
    case "$out" in
      *'FAILED: 001-sources'*)
        if [ "$tries" -lt 2 ]; then
          tries=$((tries + 1))
          echo "the downloads failed: once more in $((tries == 1 ? 2 : 5)) minutes ($tries of 2)"
          sleep $((tries == 1 ? 120 : 300))
          start_again
          continue
        fi ;;
      *'FAILED: '*)
        step=$(sed -n 's/^FAILED: //p' <<<"$out" | head -1)
        if [[ "$again" != *" $step "* ]]; then
          again+="$step "
          retry_step "$step"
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
