# BLFS 13.1-systemd, Chapter 35. Xfce Desktop: tumbler-4.20.2 (page "tumbler")
# main: https://archive.xfce.org/src/xfce/tumbler/4.20/tumbler-4.20.2.tar.bz2  md5 544cd05cf6ec8d16c8c812529d09b34b
# Required: GLib-2.88.3
# Optional: cURL-8.21.0 , FreeType-2.14.3 , gdk-pixbuf-2.44.7 , gst-plugins-base-1.28.6 , GTK-Doc-1.36.1 , libjpeg-turbo-3.2.0 , libgsf-1.14.58 , libpng-1.6.58 , Poppler-26.08.0 , FFmpegThumbnailer , libgepub , and libopenraw
# --- block 0 ---
./configure --prefix=/usr --sysconfdir=/etc &&
make
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
make install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
