#!/bin/bash
# Runs plan.tsv of this folder step by step, the same way the LFS driver (build/driver.sh) did.
# Finished steps are remembered, so running it again continues from the first unfinished step.
# scripts/build-push.sh puts this driver next to the plan of one BLFS stage.
# Stages of a step:
#   root   = as root in the builder VM (Debian), next to the LFS disk;
#   chroot = inside the LFS system, through chroot from the builder VM;
#   system = as root in the booted LFS system itself: the driver runs there.
export LFS=/mnt/lfs
export TERM=xterm
umask 022
B=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)   # for example /opt/blfs-build
NAME=${B##*/}
LOGS=$B/logs
STATE=$B/state
SRC=/sources/blfs                                 # BLFS sources, as the LFS system sees them
mkdir -p "$LOGS" "$STATE"
rm -f "$LOGS/FAILED" "$LOGS/FINISHED"
# Ninja starts as many jobs as there are cores, and a big C++ build needs up to 2 GB for each:
# LLVM with 12 jobs in 11 GB ran out of memory. The LFS book's Ninja (chapter 8) reads NINJAJOBS
# for this: here one job per 2 GB of memory, but not more than there are cores.
NINJAJOBS=$(( $(awk '/^MemTotal:/ {print $2}' /proc/meminfo) / 2097152 ))
[ "$NINJAJOBS" -ge 1 ] || NINJAJOBS=1
[ "$NINJAJOBS" -le "$(nproc)" ] || NINJAJOBS=$(nproc)

# LFS book 7.3, safe to repeat.
mount_vkfs() {
  mountpoint -q $LFS || mount -v $LFS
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
  # Name lookups inside the chroot. LFS's /etc/resolv.conf points to
  # /run/systemd/resolve/stub-resolv.conf, and /run is empty here. Put the builder's resolver
  # there: it lives only in this temporary /run and is gone after the build.
  mkdir -p $LFS/run/systemd/resolve
  cat /etc/resolv.conf > $LFS/run/systemd/resolve/stub-resolv.conf
}

copy_for_chroot() {
  mkdir -p $LFS/sources/$NAME
  cp -a $B/step.sh $B/steps $LFS/sources/$NAME/
  # the public key for user lfs (scripts/build-push.sh), when the plan has one
  [ ! -e $B/authorized_keys ] || cp -a $B/authorized_keys $LFS/sources/$NAME/
}

while IFS=$'\t' read -r name stage tarball; do
  [ -e "$STATE/$name" ] && continue
  echo "$(date '+%F %T') START  $name" >> "$LOGS/progress.log"
  start=$(date +%s)
  log="$LOGS/$name.log"
  {
    case "$stage" in
      root)
        bash --noprofile --norc $B/step.sh root "$B/steps/$name.sh" "$LFS$SRC" "$tarball"
        ;;
      chroot)
        mount_vkfs && copy_for_chroot &&
        chroot "$LFS" /usr/bin/env -i \
          HOME=/root \
          TERM="$TERM" \
          PS1='(lfs chroot) \u:\w\$ ' \
          PATH=/usr/bin:/usr/sbin \
          MAKEFLAGS="-j$(nproc)" \
          NINJAJOBS="$NINJAJOBS" \
          TESTSUITEFLAGS="-j$(nproc)" \
          /bin/bash --login /sources/$NAME/step.sh chroot "/sources/$NAME/steps/$name.sh" $SRC "$tarball"
        ;;
      system)
        # The same clean environment as in chroot, without the chroot.
        /usr/bin/env -i \
          HOME=/root \
          TERM="$TERM" \
          PS1='\u:\w\$ ' \
          PATH=/usr/bin:/usr/sbin \
          MAKEFLAGS="-j$(nproc)" \
          NINJAJOBS="$NINJAJOBS" \
          TESTSUITEFLAGS="-j$(nproc)" \
          /bin/bash --login $B/step.sh system "$B/steps/$name.sh" $SRC "$tarball"
        ;;
      *)
        echo "unknown stage: $stage"; false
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
