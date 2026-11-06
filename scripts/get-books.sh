#!/bin/bash
# Downloads the LFS and BLFS 13.1-systemd books (one-page html) and the LFS checksum list from
# linuxfromscratch.org and checks them against books.sha256. The extractors read them from book/
# and blfs/book/. Files already there are not downloaded again, only checked.
set -euo pipefail
cd "$(dirname "$0")/.."
L=https://www.linuxfromscratch.org/lfs/downloads/13.1-systemd
B=https://www.linuxfromscratch.org/blfs/downloads/13.1-systemd
get() {
  if [ ! -e "$2" ]; then
    mkdir -p "$(dirname "$2")"
    curl -fsSL --retry 3 -o "$2.part" "$1"
    mv "$2.part" "$2"
  fi
}
get $L/LFS-BOOK-13.1-NOCHUNKS.html book/LFS-BOOK-13.1-NOCHUNKS.html
get $L/md5sums book/md5sums
get $B/BLFS-BOOK-13.1-systemd-nochunks.html blfs/book/BLFS-BOOK-13.1-systemd-nochunks.html
sha256sum -c books.sha256
