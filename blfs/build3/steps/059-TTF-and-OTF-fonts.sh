# BLFS 13.1-systemd, Chapter 24. Graphical Environments: TTF and OTF fonts (page "TTF-and-OTF-fonts")
# --- block 0 ---
# The book's example, the DejaVu fonts (DEJAVU_DL in gen_blfs.py): this step runs in their unpacked folder.
install -v -d -m755 /usr/share/fonts/dejavu &&
install -v -m644 ttf/*.ttf /usr/share/fonts/dejavu &&
fc-cache -v /usr/share/fonts/dejavu
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
