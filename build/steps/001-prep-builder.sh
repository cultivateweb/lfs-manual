# Book 2.2: /bin/sh must be bash, awk must be gawk, yacc must be bison.
# Debian 13 ignores "dpkg-reconfigure dash", so the link is changed directly.
ln -sfv bash /usr/bin/sh
update-alternatives --set awk /usr/bin/gawk
ls -l /bin/sh /usr/bin/awk /usr/bin/yacc
