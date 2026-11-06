# Book 3.1: same files as wget-list, from the official mirror's single archive.
mkdir -pv $LFS/sources
chmod -v a+wt $LFS/sources
cd $LFS/sources
if [ ! -e .unpacked ]; then
  wget -nv -c -O /root/lfs-packages-13.1.tar https://ftp.osuosl.org/pub/lfs/lfs-packages/lfs-packages-13.1.tar
  tar -xf /root/lfs-packages-13.1.tar --strip-components=1 -C $LFS/sources
  touch .unpacked
fi
cp -v /opt/lfs-build/md5sums md5sums.book
md5sum -c md5sums.book
rm -f /root/lfs-packages-13.1.tar
chown root:root $LFS/sources/*
