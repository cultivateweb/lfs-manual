# --- block 0 ---
find man -name Makefile.in -exec sed -i 's/getspnam\.3 / /' {} \;
find man -name Makefile.in -exec sed -i 's/passwd\.5 / /'   {} \;
# --- block 1 ---
sed -e 's:#ENCRYPT_METHOD SHA512:ENCRYPT_METHOD YESCRYPT:' \
    -e 's:/var/spool/mail:/var/mail:'                      \
    -e '/PATH=/{s@/sbin:@@;s@/bin:@@}'                     \
    -i etc/login.defs
# --- block 2 ---
touch /usr/bin/passwd
./configure --sysconfdir=/etc   \
            --disable-static    \
            --with-{b,yes}crypt \
            --without-libbsd    \
            --disable-logind    \
            --with-group-name-max-length=32
# --- block 3 ---
make
# --- block 4 ---
make exec_prefix=/usr install
make -C man install-man
# --- block 5 ---
pwconv
# --- block 6 ---
grpconv
# --- block 7 ---
mkdir -p /etc/default
useradd -D --gid 999
# --- block 8 ---
sed -i '/MAIL/s/yes/no/' /etc/default/useradd
# --- block 9 ---
touch /etc/sub{u,g}id
# --- block 10 (blank filled in / trimmed) ---
echo 'root:lfs' | chpasswd
