# The pages "bubblewrap", "alsa-lib", "upower" ask for kernel options, "if needed".
# The kernel of stage 3 has them all already, so it is not built again: this step proves it.
bad=0
for o in NAMESPACES USER_NS SOUND SND; do grep -Eq "^CONFIG_$o=(y|m)$" /boot/config-7.1.8 || { echo "NOT ENABLED: $o"; bad=1; }; done
[ "$bad" = 0 ]
grep -E "^CONFIG_(NAMESPACES|USER_NS|SOUND|SND)=" /boot/config-7.1.8
