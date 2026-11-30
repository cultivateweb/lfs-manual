# Book 2.2: /bin/sh must be bash, awk must be gawk, yacc must be bison.
# Debian 13 ignores "dpkg-reconfigure dash", so the link is changed directly. A builder made of LFS
# (BUILDER=lfs, scripts/vm-common.sh) has all three links already, and no update-alternatives.
ln -sfv bash /usr/bin/sh
if command -v update-alternatives >/dev/null; then update-alternatives --set awk /usr/bin/gawk; fi
ls -l /bin/sh /usr/bin/awk /usr/bin/yacc
