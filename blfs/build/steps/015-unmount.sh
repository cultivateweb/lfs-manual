# As at the end of the LFS build: take away what the chroot needed, then flush the disk.
for d in dev/pts dev/shm dev run proc sys; do
  if mountpoint -q $LFS/$d; then umount -v $LFS/$d; fi
done
rm -rf $LFS/sources/blfs-build
sync
fstrim -v $LFS || true
