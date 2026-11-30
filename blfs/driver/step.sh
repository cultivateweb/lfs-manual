#!/bin/bash
# Runs one generated step, the way the book asks: unpack, cd, commands, clean up.
# Usage: step.sh <stage> <script> <sources-dir> <tarball or ->
# The same as build/step.sh of the LFS build, without the stage of user lfs, and with the stage
# system: as root in the booted LFS system.
set -e
stage=$1 script=$2 sources=$3 tarball=$4
if [ "$tarball" != - ]; then
  cd "$sources"
  case "$tarball" in
    *.zip)
      # BLFS, DocBook-4.5 XML DTD: "The package source is distributed in zip format and you can
      # use the python3 -m zipfile -e <name>.zip <name> command to extract it."
      top=${tarball%.zip}
      rm -rf "$top"
      python3 -m zipfile -e "$tarball" "$top"
      ;;
    *)
      # The first name in the archive, without a leading "./": AppStream's lists "./AppStream-1.1.6/"
      # first, Firefox's (for SpiderMonkey) lists "./" alone, then "firefox-140.14.0/...".
      top=$(tar -tf "$tarball" | sed 's|^\./||' | grep -v '^$' | head -n1 | cut -d/ -f1)
      case "$top" in ''|.|..) echo "bad top directory in $tarball: '$top'"; exit 1 ;; esac
      rm -rf "$top"
      tar -xf "$tarball"
      ;;
  esac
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
