# BLFS 13.1-systemd, Chapter 33. GNOME Libraries and Desktop: evolution-data-server-3.60.2 (page "evolution-data-server")
# main: https://download.gnome.org/sources/evolution-data-server/3.60/evolution-data-server-3.60.2.tar.xz  md5 933c4804d9d2ba99f93fc26005282a3f
# Required: libical-4.0.5 , libsecret-0.21.7 , and nss-3.126
# Recommended: gnome-online-accounts-3.58.1 , GLib-2.88.3 (with GObject Introspection), GTK-3.24.52 , GTK-4.22.4 , ICU-78.3 , libcanberra-0.30 , libgweather-4.6.0 , Vala-0.56.19 , and WebKitGTK-2.52.5
# Optional: GTK-Doc-1.36.1 , MIT Kerberos V5-1.22.2 , a MTA (that provides a sendmail command), OpenLDAP-2.7.0 , Berkeley DB (deprecated), and libphonenumber
# --- block 0 ---
mkdir build &&
cd    build &&

cmake -D CMAKE_INSTALL_PREFIX=/usr \
      -D SYSCONF_INSTALL_DIR=/etc  \
      -D ENABLE_VALA_BINDINGS=ON   \
      -D ENABLE_INSTALLED_TESTS=ON \
      -D WITH_OPENLDAP=OFF         \
      -D WITH_KRB5=OFF             \
      -D ENABLE_INTROSPECTION=ON   \
      -D ENABLE_GTK_DOC=OFF        \
      -D WITH_LIBDB=OFF            \
      -W no-author -G Ninja ..     &&
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 0 failed: exit $rc"; exit $rc; }
# --- block 1 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
