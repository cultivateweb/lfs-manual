mountpoint -q $LFS/dev/shm && umount $LFS/dev/shm
umount $LFS/dev/pts
umount $LFS/{sys,proc,run,dev}
# Book 7.15 backup, with zstd instead of xz and without the sources.
cd $LFS
tar --zstd --exclude=./sources -cpf /root/lfs-temp-tools-13.1-systemd.tar.zst .
ls -lh /root/lfs-temp-tools-13.1-systemd.tar.zst
