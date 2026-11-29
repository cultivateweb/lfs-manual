#!/bin/bash
# Short build status: steps done out of the total, current step, failure if any. On a failure also
# the kernel's last words about crashed programs ("trap invalid opcode ... in libffi.so"), if any.
source "$(dirname "$0")/vm-common.sh"
D=/mnt/lfs; [ "$BUILD_HOST" = lfs ] && D=/
build_ssh "B=$BUILD_REMOTE; D=$D; "'total=$(wc -l < $B/plan.tsv); done=$(ls $B/state 2>/dev/null | wc -l); echo "steps: $done / $total"; tail -n ${1:-3} $B/logs/progress.log 2>/dev/null; [ -e $B/logs/FAILED ] && { echo "FAILED: $(cat $B/logs/FAILED)"; dmesg 2>/dev/null | grep -E "traps:|segfault at" | tail -3; }; [ -e $B/logs/FINISHED ] && echo "FINISHED: $(cat $B/logs/FINISHED)"; [ -e $B/logs/STOPPED ] && echo "STOPPED before: $(cat $B/logs/STOPPED)"; uptime; df -h $D 2>/dev/null | tail -1'
