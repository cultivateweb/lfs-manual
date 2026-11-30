# Shared settings for the scripts that drive the builder VM. Source this file.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VM="$ROOT/vm"
SSH_PORT=2260
# Cores and memory of the virtual machines (vm-start.sh, lfs-start.sh). A GitHub machine has 4
# cores, so the build there runs with VM_CPUS=4.
VM_CPUS=${VM_CPUS:-12}
VM_MEM=${VM_MEM:-8G}
# The processor the machines show to the system inside. At home it is this computer's own
# ("host"). On GitHub one job may get a machine with another processor than the job before it,
# and the book builds some programs for the processor they are built on: libffi with
# --with-gcc-arch=native, GMP with the code it picks for that processor. Moved to a processor
# without those instructions, such a program stops with "Illegal instruction". So on GitHub every
# machine shows one model, whose instructions every GitHub machine has: VM_CPU_MODEL=Haswell-v2,-pcid
# (.github/workflows). Without pcid: only the kernel uses it, and KVM on AMD processors does not
# give it.
VM_CPU_MODEL=${VM_CPU_MODEL:-host}
# What the builder VM is (vm-create.sh, vm-start.sh, build-start.sh):
#   debian  Debian 13 from its cloud image, set up by cloud-init. The default: the very first LFS
#           can only be built on another system.
#   lfs     a finished LFS system with BLFS stage 1 (wget, OpenSSH), such as the disk lfs-disk of a
#           GitHub run. vm-create.sh copies it from BUILDER_DISK and readies the copy with
#           builder-prep.py. It meets the book's list of what the builder needs (chapter 2.2).
BUILDER=${BUILDER:-debian}
case "$BUILDER" in
  debian|lfs) ;;
  *) echo "BUILDER must be debian or lfs, not '$BUILDER'" >&2; exit 1 ;;
esac
SSH_OPTS=(-F /dev/null -i "$VM/ssh/id_ed25519" -p "$SSH_PORT"
          -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o LogLevel=ERROR
          -o ConnectTimeout=5 -o ServerAliveInterval=30
          -o IdentitiesOnly=yes -o IdentityAgent=none)
vm_ssh() { ssh "${SSH_OPTS[@]}" root@127.0.0.1 "$@"; }
# Which build the build-*.sh helpers work with:
#   BUILD=lfs    the main book, in the builder VM (the default);
#   BUILD=blfs   BLFS stage 1, in the builder VM, through chroot;
#   BUILD=blfs2  BLFS stage 2, inside the booted LFS system itself (scripts/lfs-start.sh);
#   BUILD=blfs3  BLFS stage 3, graphics, the same way;
#   BUILD=blfs4  BLFS stage 4, git and Rust, the same way.
#   BUILD=blfs5  BLFS stage 5, the Xfce desktop, the same way.
#   BUILD=blfs6  BLFS stage 6, thunar-volman with Gvfs and GTK 4, the same way.
#   BUILD=blfs7  BLFS stage 7, what GNOME needs from other chapters, the same way.
#   BUILD=blfs8  BLFS stage 8, GNOME itself, the same way.
# BUILD_LOCAL: the plan here; BUILD_REMOTE: where it runs; BUILD_DRIVER: the driver put next to
# it (the LFS plan has its own); BUILD_LOGS: where build-logs.sh copies the logs back.
BUILD=${BUILD:-lfs}
case "$BUILD" in
  lfs)   BUILD_LOCAL="$ROOT/build";       BUILD_REMOTE=/opt/lfs-build;         BUILD_HOST=builder
         BUILD_DRIVER=;                   BUILD_LOGS="$ROOT/logs/build" ;;
  blfs)  BUILD_LOCAL="$ROOT/blfs/build";  BUILD_REMOTE=/opt/blfs-build;        BUILD_HOST=builder
         BUILD_DRIVER="$ROOT/blfs/driver"; BUILD_LOGS="$ROOT/blfs/logs/build" ;;
  blfs2) BUILD_LOCAL="$ROOT/blfs/build2"; BUILD_REMOTE=/home/lfs/blfs-build2; BUILD_HOST=lfs
         BUILD_DRIVER="$ROOT/blfs/driver"; BUILD_LOGS="$ROOT/blfs/logs/build2" ;;
  blfs3) BUILD_LOCAL="$ROOT/blfs/build3"; BUILD_REMOTE=/home/lfs/blfs-build3; BUILD_HOST=lfs
         BUILD_DRIVER="$ROOT/blfs/driver"; BUILD_LOGS="$ROOT/blfs/logs/build3" ;;
  blfs4) BUILD_LOCAL="$ROOT/blfs/build4"; BUILD_REMOTE=/home/lfs/blfs-build4; BUILD_HOST=lfs
         BUILD_DRIVER="$ROOT/blfs/driver"; BUILD_LOGS="$ROOT/blfs/logs/build4" ;;
  blfs5) BUILD_LOCAL="$ROOT/blfs/build5"; BUILD_REMOTE=/home/lfs/blfs-build5; BUILD_HOST=lfs
         BUILD_DRIVER="$ROOT/blfs/driver"; BUILD_LOGS="$ROOT/blfs/logs/build5" ;;
  blfs6) BUILD_LOCAL="$ROOT/blfs/build6"; BUILD_REMOTE=/home/lfs/blfs-build6; BUILD_HOST=lfs
         BUILD_DRIVER="$ROOT/blfs/driver"; BUILD_LOGS="$ROOT/blfs/logs/build6" ;;
  blfs7) BUILD_LOCAL="$ROOT/blfs/build7"; BUILD_REMOTE=/home/lfs/blfs-build7; BUILD_HOST=lfs
         BUILD_DRIVER="$ROOT/blfs/driver"; BUILD_LOGS="$ROOT/blfs/logs/build7" ;;
  blfs8) BUILD_LOCAL="$ROOT/blfs/build8"; BUILD_REMOTE=/home/lfs/blfs-build8; BUILD_HOST=lfs
         BUILD_DRIVER="$ROOT/blfs/driver"; BUILD_LOGS="$ROOT/blfs/logs/build8" ;;
  *) echo "BUILD must be lfs, blfs, blfs2, blfs3, blfs4, blfs5, blfs6, blfs7 or blfs8, not '$BUILD'" >&2; exit 1 ;;
esac
# The finished LFS system while it runs on its own (scripts/run-lfs.sh): SSH as user lfs, with a key.
LFS_SSH_PORT=2261
LFS_SSH_OPTS=(-F /dev/null -i "$VM/ssh/lfs_ed25519" -p "$LFS_SSH_PORT"
              -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o LogLevel=ERROR
              -o ConnectTimeout=5 -o IdentitiesOnly=yes -o IdentityAgent=none)
lfs_ssh() { ssh "${LFS_SSH_OPTS[@]}" lfs@127.0.0.1 "$@"; }
# The password of user lfs (gen_blfs.py, USER_PASSWORD), for sudo.
LFS_PASSWORD=lfs
# SSH to wherever the chosen build runs.
build_ssh() { if [ "$BUILD_HOST" = lfs ]; then lfs_ssh "$@"; else vm_ssh "$@"; fi; }
