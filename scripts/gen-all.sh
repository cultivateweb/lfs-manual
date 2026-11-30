#!/bin/bash
# Rebuilds every plan from the books: LFS (build/), BLFS stage 1 (blfs/build/), stage 2
# (blfs/build2/), stage 3 (blfs/build3/), stage 4 (blfs/build4/), stage 5 (blfs/build5/),
# stage 6 (blfs/build6/), stage 7 (blfs/build7/) and stage 8 (blfs/build8/).
# Run scripts/get-books.sh first. After a change to an extractor or a generator, run this and
# commit the plans together with the change: the check on GitHub compares them.
set -euo pipefail
cd "$(dirname "$0")/.."
python3 -I scripts/book_extract.py book/LFS-BOOK-13.1-NOCHUNKS.html book/book.json
python3 -I scripts/gen_build.py book/book.json book/md5sums build
python3 -I scripts/blfs_extract.py blfs/book/BLFS-BOOK-13.1-systemd-nochunks.html blfs/book.json
python3 -I scripts/gen_blfs.py 1 blfs/book.json blfs/build
python3 -I scripts/gen_blfs.py 2 blfs/book.json blfs/build2
python3 -I scripts/gen_blfs.py 3 blfs/book.json blfs/build3
python3 -I scripts/gen_blfs.py 4 blfs/book.json blfs/build4
python3 -I scripts/gen_blfs.py 5 blfs/book.json blfs/build5
python3 -I scripts/gen_blfs.py 6 blfs/book.json blfs/build6
python3 -I scripts/gen_blfs.py 7 blfs/book.json blfs/build7
python3 -I scripts/gen_blfs.py 8 blfs/book.json blfs/build8
