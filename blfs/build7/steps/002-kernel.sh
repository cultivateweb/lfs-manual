# Stage 7, the kernel: LFS 13.1 chapter 10.3 "Linux-7.1.8" once more, with the same commands
# as when LFS was built (build/steps/127-ch10-kernel.sh), plus the options of the pages of stages 2, 3, 5 and 6,
# as the kernel that runs now has them, of the pages "power-profiles-daemon" and "gpm", and of the page
# "localsearch" of stage 8: the system boots between the two stages anyway.
# Not of "cups" and "NetworkManager" (KERNEL_SKIP in gen_blfs.py).
# The system runs the new kernel after the next boot.
make mrproper
make defconfig
make kvm_guest.config
for o in PSI CGROUPS MEMCG CGROUP_SCHED RELOCATABLE RANDOMIZE_BASE STACKPROTECTOR STACKPROTECTOR_STRONG NET INET IPV6 DEVTMPFS DEVTMPFS_MOUNT DMIID SYSFB_SIMPLEFB TTY DRM DRM_PANIC DRM_FBDEV_EMULATION DRM_SIMPLEDRM FRAMEBUFFER_CONSOLE INOTIFY_USER TMPFS TMPFS_POSIX_ACL PCI PCI_MSI IOMMU_SUPPORT IRQ_REMAP X86_X2APIC VIRTIO_PCI VIRTIO_BLK VIRTIO_NET EXT4_FS; do scripts/config --enable $o; done
for o in WERROR PSI_DEFAULT_DISABLED IKHEADERS RT_GROUP_SCHED EXPERT UEVENT_HELPER FW_LOADER_USER_HELPER LEGACY_TIOCSTI; do scripts/config --disable $o; done
scripts/config --set-str DRM_PANIC_SCREEN kmsg
# BLFS 13.1, page "iptables", "Kernel Configuration": the options it asks for.
for o in NET NETFILTER NETFILTER_ADVANCED NF_CONNTRACK NETFILTER_XTABLES NETFILTER_XTABLES_LEGACY NETFILTER_XT_TARGET_LOG IP_NF_IPTABLES IP_NF_NAT; do scripts/config --enable $o; done
# BLFS 13.1, page "linux-pam", "Kernel Configuration": the options it asks for.
for o in AUDIT; do scripts/config --enable $o; done
# BLFS 13.1, page "polkit", "Kernel Configuration": the options it asks for.
for o in NAMESPACES USER_NS; do scripts/config --enable $o; done
# BLFS 13.1, page "mesa", "Kernel Configuration": the options chosen from it (KERNEL_PICK in gen_blfs.py).
for o in DRM DRM_VGEM; do scripts/config --enable $o; done
# BLFS 13.1, page "xorg-server", "Kernel Configuration": the options chosen from it (KERNEL_PICK in gen_blfs.py).
for o in DRM DRM_BOCHS SYSFB_SIMPLEFB DRM_SIMPLEDRM; do scripts/config --enable $o; done
# BLFS 13.1, page "libevdev", "Kernel Configuration": the options chosen from it (KERNEL_PICK in gen_blfs.py).
for o in INPUT INPUT_EVDEV; do scripts/config --enable $o; done
# BLFS 13.1, page "bubblewrap", "Kernel Configuration": the options it asks for.
for o in NAMESPACES USER_NS; do scripts/config --enable $o; done
# BLFS 13.1, page "alsa-lib", "Kernel Configuration": the options it asks for.
for o in SOUND SND; do scripts/config --enable $o; done
# BLFS 13.1, page "upower", "Kernel Configuration": the options it asks for.
for o in NAMESPACES USER_NS; do scripts/config --enable $o; done
# BLFS 13.1, page "gtk4", "Kernel Configuration": the options it asks for.
for o in UDMABUF; do scripts/config --enable $o; done
# BLFS 13.1, page "fuse3", "Kernel Configuration": the options chosen from it (KERNEL_PICK in gen_blfs.py).
for o in FUSE_FS; do scripts/config --enable $o; done
# BLFS 13.1, page "lvm2", "Kernel Configuration": the options it asks for.
for o in BLK_DEV BLK_DEV_RAM MD BLK_DEV_DM DM_CRYPT DM_SNAPSHOT DM_THIN_PROVISIONING DM_CACHE DM_MIRROR DM_ZERO DM_DELAY MAGIC_SYSRQ; do scripts/config --enable $o; done
# BLFS 13.1, page "cryptsetup", "Kernel Configuration": the options chosen from it (KERNEL_PICK in gen_blfs.py).
for o in MD BLK_DEV_DM DM_CRYPT CRYPTO CRYPTO_AES CRYPTO_XTS CRYPTO_SHA256 CRYPTO_USER_API_SKCIPHER; do scripts/config --enable $o; done
# BLFS 13.1, page "power-profiles-daemon", "Kernel Configuration": the options it asks for.
for o in CPU_FREQ CPU_FREQ_GOV_PERFORMANCE CPU_FREQ_GOV_POWERSAVE; do scripts/config --enable $o; done
# BLFS 13.1, page "gpm", "Kernel Configuration": the options it asks for.
for o in INPUT INPUT_MOUSEDEV; do scripts/config --enable $o; done
# BLFS 13.1, page "localsearch", "Kernel Configuration": the options chosen from it (KERNEL_PICK in gen_blfs.py).
for o in SECURITY SECURITY_LANDLOCK; do scripts/config --enable $o; done
make olddefconfig
# the book says the system may not boot without these: prove they took effect
bad=0
for o in PSI CGROUPS MEMCG CGROUP_SCHED RELOCATABLE RANDOMIZE_BASE STACKPROTECTOR STACKPROTECTOR_STRONG NET INET IPV6 DEVTMPFS DEVTMPFS_MOUNT DMIID SYSFB_SIMPLEFB TTY DRM DRM_PANIC DRM_FBDEV_EMULATION DRM_SIMPLEDRM FRAMEBUFFER_CONSOLE INOTIFY_USER TMPFS TMPFS_POSIX_ACL PCI PCI_MSI IOMMU_SUPPORT IRQ_REMAP X86_X2APIC VIRTIO_PCI VIRTIO_BLK VIRTIO_NET EXT4_FS; do grep -q "^CONFIG_$o=y" .config || { echo "NOT ENABLED: $o"; bad=1; }; done
for o in WERROR PSI_DEFAULT_DISABLED IKHEADERS RT_GROUP_SCHED EXPERT UEVENT_HELPER FW_LOADER_USER_HELPER LEGACY_TIOCSTI; do ! grep -q "^CONFIG_$o=y" .config || { echo "NOT DISABLED: $o"; bad=1; }; done
grep -q '^CONFIG_DRM_PANIC_SCREEN="kmsg"' .config || { echo 'NOT SET: DRM_PANIC_SCREEN'; bad=1; }
[ "$bad" = 0 ]
# BLFS: prove the options of these pages took effect
for o in NET NETFILTER NETFILTER_ADVANCED NF_CONNTRACK NETFILTER_XTABLES NETFILTER_XTABLES_LEGACY NETFILTER_XT_TARGET_LOG IP_NF_IPTABLES IP_NF_NAT IP_NF_IPTABLES_LEGACY IP_NF_FILTER NETFILTER_XT_MATCH_CONNTRACK AUDIT NAMESPACES USER_NS DRM DRM_VGEM DRM_BOCHS SYSFB_SIMPLEFB DRM_SIMPLEDRM INPUT INPUT_EVDEV SOUND SND UDMABUF FUSE_FS BLK_DEV BLK_DEV_RAM MD BLK_DEV_DM DM_CRYPT DM_SNAPSHOT DM_THIN_PROVISIONING DM_CACHE DM_MIRROR DM_ZERO DM_DELAY MAGIC_SYSRQ CRYPTO CRYPTO_AES CRYPTO_XTS CRYPTO_SHA256 CRYPTO_USER_API_SKCIPHER CPU_FREQ CPU_FREQ_GOV_PERFORMANCE CPU_FREQ_GOV_POWERSAVE INPUT_MOUSEDEV SECURITY SECURITY_LANDLOCK; do grep -Eq "^CONFIG_$o=(y|m)$" .config || { echo "NOT ENABLED: $o"; bad=1; }; done
# Page "localsearch": landlock in the list LSM (KERNEL_LIST in gen_blfs.py).
grep -Eq '^CONFIG_LSM="([^"]*,)?landlock(,[^"]*)?"$' .config || { echo "NOT IN THE LIST LSM: landlock"; bad=1; }
[ "$bad" = 0 ]
make
# The new kernel replaces what LFS installed. Keep what works now, once, to put it back by
# hand if the new kernel does not boot (README: "Если новое ядро не загрузится").
for f in /boot/vmlinuz-7.1.8-lfs-13.1-systemd /boot/System.map-7.1.8 /boot/config-7.1.8 /lib/modules/7.1.8; do
  [ -e $f.before-gnome ] || cp -a $f $f.before-gnome
done
ls -ld /boot/*.before-gnome /lib/modules/*.before-gnome
# The book's "cp -iv" asks before it replaces a file, and nobody is here to answer.
rm -fv /boot/vmlinuz-7.1.8-lfs-13.1-systemd /boot/System.map-7.1.8 /boot/config-7.1.8
# Modules of the old kernel must not stay next to the new ones.
rm -rf /lib/modules/7.1.8
make modules_install
cp -iv arch/x86/boot/bzImage /boot/vmlinuz-7.1.8-lfs-13.1-systemd
cp -iv System.map /boot/System.map-7.1.8
cp -iv .config /boot/config-7.1.8
cp -r Documentation -T /usr/share/doc/linux-7.1.8
# What changed in the configuration, for the log (a script that comes with the kernel).
scripts/diffconfig /boot/config-7.1.8.before-gnome /boot/config-7.1.8
