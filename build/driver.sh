#!/bin/bash
# Runs build/plan.tsv on the builder VM, step by step. Finished steps are remembered,
# so running it again continues from the first unfinished step.
# To stop between two steps: touch /opt/lfs-build/STOP. The driver then stops before its next
# step and writes logs/STOPPED; the next run goes on from that step.
export LFS=/mnt/lfs
export TERM=xterm
umask 022
B=/opt/lfs-build
LOGS=$B/logs
STATE=$B/state
mkdir -p "$LOGS" "$STATE"
rm -f "$LOGS/FAILED" "$LOGS/FINISHED" "$LOGS/STOPPED" "$B/STOP"

# Book 7.3, safe to repeat after a reboot or after the backup step unmounted everything.
mount_vkfs() {
  mkdir -p $LFS/{dev,proc,sys,run}
  mountpoint -q $LFS/dev || mount -v --bind /dev $LFS/dev
  mountpoint -q $LFS/dev/pts || mount -vt devpts devpts -o gid=5,mode=0620 $LFS/dev/pts
  mountpoint -q $LFS/proc || mount -vt proc proc $LFS/proc
  mountpoint -q $LFS/sys || mount -vt sysfs sysfs $LFS/sys
  mountpoint -q $LFS/run || mount -vt tmpfs tmpfs $LFS/run
  if [ -h $LFS/dev/shm ]; then
    install -v -d -m 1777 $LFS$(realpath /dev/shm)
  else
    mountpoint -q $LFS/dev/shm || mount -vt tmpfs -o nosuid,nodev tmpfs $LFS/dev/shm
  fi
}

copy_for_chroot() {
  mkdir -p $LFS/sources/lfs-build
  cp -a $B/step.sh $B/steps $LFS/sources/lfs-build/
}

while IFS=$'\t' read -r name stage tarball; do
  [ -e "$STATE/$name" ] && continue
  if [ -e "$B/STOP" ]; then
    rm -f "$B/STOP"
    echo "$(date '+%F %T') STOP   before $name" >> "$LOGS/progress.log"
    echo "$name" > "$LOGS/STOPPED"
    exit 0
  fi
  echo "$(date '+%F %T') START  $name" >> "$LOGS/progress.log"
  start=$(date +%s)
  log="$LOGS/$name.log"
  {
    case "$stage" in
      root)
        bash --noprofile --norc $B/step.sh root "$B/steps/$name.sh" "$LFS/sources" "$tarball"
        ;;
      lfs)
        su lfs -s /bin/bash -c "exec env -i HOME=/home/lfs TERM=$TERM /bin/bash --noprofile --norc $B/step.sh lfs $B/steps/$name.sh $LFS/sources $tarball"
        ;;
      chroot)
        mount_vkfs && copy_for_chroot &&
        chroot "$LFS" /usr/bin/env -i \
          HOME=/root \
          TERM="$TERM" \
          PS1='(lfs chroot) \u:\w\$ ' \
          PATH=/usr/bin:/usr/sbin \
          MAKEFLAGS="-j$(nproc)" \
          TESTSUITEFLAGS="-j$(nproc)" \
          /bin/bash --login /sources/lfs-build/step.sh chroot "/sources/lfs-build/steps/$name.sh" /sources "$tarball"
        ;;
    esac
  } > "$log" 2>&1 < /dev/null
  rc=$?
  secs=$(( $(date +%s) - start ))
  if [ $rc -ne 0 ]; then
    echo "$(date '+%F %T') FAILED $name exit=$rc after ${secs}s" >> "$LOGS/progress.log"
    echo "$name" > "$LOGS/FAILED"
    exit 1
  fi
  echo "$(date '+%F %T') OK     $name ${secs}s" >> "$LOGS/progress.log"
  printf '%s\t%s\n' "$name" "$secs" >> "$LOGS/timings.tsv"
  touch "$STATE/$name"
done < $B/plan.tsv
date '+%F %T' > "$LOGS/FINISHED"
