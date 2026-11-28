#!/bin/bash
# Live view of the build: which step is running and what the compiler prints right now.
# Closing this view does not affect the build.
B=$(cd "$(dirname "$0")" && pwd)
L=$B/logs
total=$(wc -l < "$B/plan.tsv")
cur=
tailpid=
trap '[ -n "$tailpid" ] && kill "$tailpid" 2>/dev/null' EXIT
while :; do
  new=$(ls -t "$L"/[0-9]*.log 2>/dev/null | head -n1)
  if [ -n "$new" ] && [ "$new" != "$cur" ]; then
    [ -n "$tailpid" ] && kill "$tailpid" 2>/dev/null
    cur=$new
    printf '\n\033[1;32m=== шаг %s из %s: %s ===\033[0m\n\n' \
      "$(( $(ls "$B/state" | wc -l) + 1 ))" "$total" "$(basename "$cur" .log | cut -d- -f2-)"
    tail -n 15 -f "$cur" &
    tailpid=$!
  fi
  if [ -e "$L/FAILED" ]; then
    sleep 1
    printf '\n\033[1;31m=== сборка остановилась на шаге: %s ===\033[0m\n' "$(cat "$L/FAILED")"
    exit 1
  fi
  if [ -e "$L/FINISHED" ]; then
    sleep 1
    printf '\n\033[1;32m=== сборка завершена ===\033[0m\n'
    exit 0
  fi
  sleep 1
done
