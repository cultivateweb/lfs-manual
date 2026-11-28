#!/bin/bash
# Runs one generated step, the way the book asks: unpack, cd, commands, clean up.
# Usage: step.sh <stage> <script> <sources-dir> <tarball or ->
# The same as build/step.sh of the LFS build, without the stage of user lfs, and with the stage
# system: as root in the booted LFS system.
set -e
stage=$1 script=$2 sources=$3 tarball=$4
if [ "$tarball" != - ]; then
  cd "$sources"
  top=$(tar -tf "$tarball" | head -n1 | cut -d/ -f1)
  case "$top" in ''|.|..) echo "bad top directory in $tarball: '$top'"; exit 1 ;; esac
  rm -rf "$top"
  tar -xf "$tarball"
  cd "$top"
  . "$script"
  cd "$sources"
  rm -rf "$top"
else
  case "$stage" in
    chroot) cd / ;;
    root|system) cd /root ;;
  esac
  . "$script"
fi
