#!/bin/bash
# Copies the logs of the chosen build back here: BUILD=blfs2 scripts/build-logs.sh -> blfs/logs/build2/
set -euo pipefail
source "$(dirname "$0")/vm-common.sh"
mkdir -p "$BUILD_LOGS"
build_ssh "tar -C $BUILD_REMOTE/logs -cf - ." | tar -C "$BUILD_LOGS" -xf -
ls "$BUILD_LOGS" | wc -l
