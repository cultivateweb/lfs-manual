# --- block 0 ---
sed -i /ARPD/d Makefile
rm -fv man/man8/arpd.8
# --- block 1 ---
make NETNS_RUN_DIR=/run/netns
# --- block 2 ---
make SBINDIR=/usr/sbin install
# --- block 3 ---
install -vDm644 COPYING README* -t /usr/share/doc/iproute2-7.1.0
