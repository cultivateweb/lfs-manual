# BLFS 3, "Configuring for Adding Users": useradd -m copies /etc/skel into the new home.
# In group wheel, so the rule from the Sudo page (%wheel ALL=(ALL) ALL) lets it use sudo.
id lfs >/dev/null 2>&1 || useradd -m -G wheel -s /bin/bash lfs
echo 'lfs:lfs' | chpasswd
# BLFS OpenSSH page: log in with a key instead of a password. The key pair is made on the
# computer that runs the VMs (vm/ssh/lfs_ed25519, by scripts/vm-create.sh). Only its public
# half comes here: scripts/build-push.sh puts it next to the plan as authorized_keys.
install -v -d -m 700 -o lfs -g lfs /home/lfs/.ssh
install -v -m 600 -o lfs -g lfs /sources/blfs-build/authorized_keys /home/lfs/.ssh/authorized_keys
id lfs
ls -la /home/lfs
