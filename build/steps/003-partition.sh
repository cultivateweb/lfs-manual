# Book 2.4-2.7: GPT with a BIOS boot partition plus one root partition, as in the
# book's grub.cfg example. The target is the empty second virtual disk of the VM.
if ! blkid /dev/vdb2 >/dev/null 2>&1; then
  [ -z "$(lsblk -no PARTTYPE /dev/vdb | tr -d '[:space:]')" ] || { echo 'disk is not empty'; exit 1; }
  sfdisk /dev/vdb <<'SF'
label: gpt
size=1MiB, type=21686148-6449-6E6F-744E-656564454649, name="BIOS boot"
type=0FC63DAF-8483-4772-8E79-3D69D8477DE4, name="LFS root"
SF
  udevadm settle
  mkfs -v -t ext4 /dev/vdb2
fi
mkdir -pv $LFS
mountpoint -q $LFS || mount -v -t ext4 /dev/vdb2 $LFS
grep -q "^/dev/vdb2 " /etc/fstab || echo "/dev/vdb2 $LFS ext4 defaults 0 0" >> /etc/fstab
chown root:root $LFS
chmod 755 $LFS
lsblk -f /dev/vdb
