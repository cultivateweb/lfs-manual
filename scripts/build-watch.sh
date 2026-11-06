#!/bin/bash
# Shows the build live in this terminal. Press Ctrl-C to leave: the build keeps going.
source "$(dirname "$0")/vm-common.sh"
build_ssh -t "bash $BUILD_REMOTE/watch.sh"
echo
read -r -p 'Просмотр закрыт, сборка на него не влияет. Нажми Enter, чтобы закрыть окно. ' _
