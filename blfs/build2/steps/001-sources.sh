# BLFS sources of this stage go to /sources/blfs. The LFS system downloads them itself, with the
# wget it got in stage 1, and checks each file against the MD5 sum the book gives on its page.
mkdir -pv /sources/blfs
cd /sources/blfs
cat > md5sums.stage2 << "EOF"
81b5edf500e2672bfbc744581ff7dc3e  iptables-1.8.13.tar.xz  https://www.netfilter.org/projects/iptables/files/iptables-1.8.13.tar.xz
EOF
while read -r md5 file url; do
  if [ ! -e "$file" ]; then
    wget -nv -O "$file.part" "$url"
    mv -v "$file.part" "$file"
  fi
done < md5sums.stage2
cut -d' ' -f1-3 md5sums.stage2 | md5sum -c
