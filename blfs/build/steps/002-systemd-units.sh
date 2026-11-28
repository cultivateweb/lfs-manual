# BLFS 2: "It is recommended that you keep the package source directory around until
# completion of your BLFS system." Other pages run "make install-<unit>" in it.
cd /sources/blfs
rm -rf blfs-systemd-units-20251204
tar -xf blfs-systemd-units-20251204.tar.xz
ls blfs-systemd-units-20251204
