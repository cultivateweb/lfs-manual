# BLFS 13.1-systemd, Chapter 24. Graphical Environments: Introduction to Xorg-7 (page "xorg7")
# --- block 0 (changed: the prefix /usr, which "the BLFS editors recommend") ---
export XORG_PREFIX="/usr"
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
export XORG_CONFIG="--prefix=$XORG_PREFIX --sysconfdir=/etc \
    --localstatedir=/var --disable-static"
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2: skipped: only for the shell zsh; the shell here is bash ---
# --- block 3 ---
cat > /etc/profile.d/xorg.sh << EOF
XORG_PREFIX="$XORG_PREFIX"
XORG_CONFIG="--prefix=\$XORG_PREFIX --sysconfdir=/etc --localstatedir=/var --disable-static"
export XORG_PREFIX XORG_CONFIG
EOF
chmod 644 /etc/profile.d/xorg.sh
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
cat > /etc/sudoers.d/xorg << EOF
Defaults env_keep += XORG_PREFIX
Defaults env_keep += XORG_CONFIG
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
# --- block 5: skipped: for a prefix other than /usr; the book: with /usr, "omit the remainder of this page" ---
# --- block 6: skipped: for a prefix other than /usr; the book: with /usr, "omit the remainder of this page" ---
# --- block 7: skipped: for a prefix other than /usr; the book: with /usr, "omit the remainder of this page" ---
# --- block 8: skipped: for a prefix other than /usr; the book: with /usr, "omit the remainder of this page" ---
# --- block 9: skipped: for a prefix other than /usr; the book: with /usr, "omit the remainder of this page" ---
# --- block 10: skipped: for a prefix other than /usr; the book: with /usr, "omit the remainder of this page" ---
