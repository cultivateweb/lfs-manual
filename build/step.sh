#!/bin/bash
# Runs one generated step, in the same order the book asks for: unpack, cd, commands, clean up.
# Usage: step.sh <stage> <script> <sources-dir> <tarball or ->
set -e
stage=$1 script=$2 sources=$3 tarball=$4
if [ "$stage" = lfs ] && [ -f ~/.bashrc ]; then
  # the book's environment for user lfs (set +h, PATH with the cross tools first)
  source ~/.bashrc
fi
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
    lfs) cd ~ ;;
    root) cd /root ;;
  esac
  . "$script"
fi
