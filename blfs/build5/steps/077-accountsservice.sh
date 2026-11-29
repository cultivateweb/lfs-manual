# BLFS 13.1-systemd, Chapter 12. System Utilities: AccountsService-26.27.3 (page "accountsservice")
# main: https://gitlab.freedesktop.org/accountsservice/accountsservice/-/archive/26.27.3/accountsservice-26.27.3.tar.bz2  md5 61f56055b9d4564ad29bab799222e386
# Required: Polkit-127
# Recommended: GLib-2.88.3 (with GObject Introspection), Systemd-261.2 (runtime), and Vala-0.56.19
# Optional: GTK-Doc-1.36.1 and xmlto-0.0.29 | Optional (for tests): dbusmock-0.38.1 and PyGObject-3.56.3
# The book's errata: required: json-c, "json-c is a required dependency of accountservice but it's missed in BLFS 13.1"
# --- block 0: skipped: fixes a test, and the test suite is not run ---
# --- block 1 ---
mkdir build &&
cd    build &&

meson setup ..            \
      --prefix=/usr       \
      --buildtype=release \
      -D admin_group=adm
rc=$?; [ $rc -eq 0 ] || { echo "block 1 failed: exit $rc"; exit $rc; }
# --- block 2 ---
ninja
rc=$?; [ $rc -eq 0 ] || { echo "block 2 failed: exit $rc"; exit $rc; }
# --- block 3 ---
ninja install
rc=$?; [ $rc -eq 0 ] || { echo "block 3 failed: exit $rc"; exit $rc; }
# --- block 4 ---
cat > /etc/polkit-1/rules.d/40-adm.rules << "EOF"
polkit.addAdminRule(function(action, subject) {
   return ["unix-group:adm"];
   });
EOF
rc=$?; [ $rc -eq 0 ] || { echo "block 4 failed: exit $rc"; exit $rc; }
