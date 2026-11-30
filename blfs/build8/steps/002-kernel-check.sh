# The page "localsearch" asks for kernel options. Stage 7 built the kernel with them
# already, so it is not built again: this step proves it.
bad=0
for o in SECURITY SECURITY_LANDLOCK; do grep -Eq "^CONFIG_$o=(y|m)$" /boot/config-7.1.8 || { echo "NOT ENABLED: $o"; bad=1; }; done
# Page "localsearch": landlock in the list LSM (KERNEL_LIST in gen_blfs.py).
grep -Eq '^CONFIG_LSM="([^"]*,)?landlock(,[^"]*)?"$' /boot/config-7.1.8 || { echo "NOT IN THE LIST LSM: landlock"; bad=1; }
[ "$bad" = 0 ]
grep -E "^CONFIG_(SECURITY|SECURITY_LANDLOCK|LSM)=" /boot/config-7.1.8
