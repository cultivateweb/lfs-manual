# BLFS sources of this stage go to /sources/blfs. The LFS system downloads them itself, with the
# wget it got in stage 1, and checks each file against the MD5 sum the book gives on its page.
# A file that does not come from the address on its page, or comes with another MD5 sum, is taken
# from the BLFS package server, as the book says (MIRROR in gen_blfs.py). A file already here is
# kept only if its MD5 sum is right.
mkdir -pv /sources/blfs
cd /sources/blfs
cat > md5sums.stage8 << "EOF"
32b0ecf86932cd45b4e7078690c8306f  librest-0.10.2.tar.xz  https://download.gnome.org/sources/librest/0.10/librest-0.10.2.tar.xz
5ec24e9d41984c50f84453a5fc92bafe  totem-pl-parser-3.26.7.tar.xz  https://download.gnome.org/sources/totem-pl-parser/3.26/totem-pl-parser-3.26.7.tar.xz
78a347ceef497c9e83abf7f644a753b0  yelp-xsl-49.0.tar.xz  https://download.gnome.org/sources/yelp-xsl/49/yelp-xsl-49.0.tar.xz
4c0dcdb7ee1222435b20acd3d7b68cd1  geocode-glib-3.26.4.tar.xz  https://download.gnome.org/sources/geocode-glib/3.26/geocode-glib-3.26.4.tar.xz
851963b653cbcf8534dff8b9e719592e  gjs-1.88.1.tar.xz  https://download.gnome.org/sources/gjs/1.88/gjs-1.88.1.tar.xz
c8028c4df62c059418d4bdcde345cbe2  gnome-autoar-0.4.5.tar.xz  https://download.gnome.org/sources/gnome-autoar/0.4/gnome-autoar-0.4.5.tar.xz
bd89f4013689edf35a039ceb1a1b7c39  gnome-menus-3.38.1.tar.xz  https://download.gnome.org/sources/gnome-menus/3.38/gnome-menus-3.38.1.tar.xz
9942aa191d657f7c39d3b5ec28b74f61  gnome-online-accounts-3.58.1.tar.xz  https://download.gnome.org/sources/gnome-online-accounts/3.58/gnome-online-accounts-3.58.1.tar.xz
e8e37df1c7a93aa5ba08be12ae7e7cad  libgee-0.20.8.tar.xz  https://download.gnome.org/sources/libgee/0.20/libgee-0.20.8.tar.xz
465db9f4f695c298d9c48dcf7f32a9c0  libgtop-2.41.3.tar.xz  https://download.gnome.org/sources/libgtop/2.41/libgtop-2.41.3.tar.xz
6d600c6af383b611a17e5828adca81a9  gweather-locations-2026.2.tar.xz  https://download.gnome.org/sources/gweather-locations/2026/gweather-locations-2026.2.tar.xz
c52f40f2e6d6708763f15eb17ce45b97  libgweather-4.6.0.tar.xz  https://download.gnome.org/sources/libgweather/4.6/libgweather-4.6.0.tar.xz
5e2388cd39322cd121be67ef398297d6  libpeas-1.38.1.tar.xz  https://download.gnome.org/sources/libpeas/1.38/libpeas-1.38.1.tar.xz
42afb4ec07d34e5158febb260b65ab76  libshumate-1.6.3.tar.xz  https://download.gnome.org/sources/libshumate/1.6/libshumate-1.6.3.tar.xz
933c4804d9d2ba99f93fc26005282a3f  evolution-data-server-3.60.2.tar.xz  https://download.gnome.org/sources/evolution-data-server/3.60/evolution-data-server-3.60.2.tar.xz
aa793424c64c06b50248969f3e9d553d  tinysparql-3.11.1.tar.xz  https://download.gnome.org/sources/tinysparql/3.11/tinysparql-3.11.1.tar.xz
ed530cddf2f30e1903e983e5542262f9  gexiv2-0.16.2.tar.xz  https://download.gnome.org/sources/gexiv2/0.16/gexiv2-0.16.2.tar.xz
1406955c072af72776fdcbb9b12dc103  localsearch-3.11.1.tar.xz  https://download.gnome.org/sources/localsearch/3.11/localsearch-3.11.1.tar.xz
7338c295034432a6e782fd20b3d04b68  gsound-1.0.3.tar.xz  https://download.gnome.org/sources/gsound/1.0/gsound-1.0.3.tar.xz
6ef350f31272babbb536cc745746adad  xdg-desktop-portal-gnome-50.0.tar.xz  https://download.gnome.org/sources/xdg-desktop-portal-gnome/50/xdg-desktop-portal-gnome-50.0.tar.xz
1a3ff8a464a4d9ebbaf112005bfed95a  dconf-0.49.0.tar.xz  https://download.gnome.org/sources/dconf/0.49/dconf-0.49.0.tar.xz
d44377b504366839bc17a70820d78413  gnome-backgrounds-50.0.tar.xz  https://download.gnome.org/sources/gnome-backgrounds/50/gnome-backgrounds-50.0.tar.xz
0c63ee25d2e2986ce4df544fe8149046  libportal-0.9.1.tar.xz  https://github.com/flatpak/libportal/releases/download/0.9.1/libportal-0.9.1.tar.xz
71354c0762363408ca4cc0449ef36219  libportal-0.9.1-qt6.9_fixes-1.patch  https://www.linuxfromscratch.org/patches/blfs/13.1/libportal-0.9.1-qt6.9_fixes-1.patch
b8a2330c5ac165178b4775e70435a473  nautilus-50.2.2.tar.xz  https://download.gnome.org/sources/nautilus/50/nautilus-50.2.2.tar.xz
8b4677d6693a6619f28d97a895f1b3be  gnome-bluetooth-47.2.tar.xz  https://download.gnome.org/sources/gnome-bluetooth/47/gnome-bluetooth-47.2.tar.xz
76c9f7b0a9ef25a3ade1afc77b32e04b  gnome-settings-daemon-50.1.tar.xz  https://download.gnome.org/sources/gnome-settings-daemon/50/gnome-settings-daemon-50.1.tar.xz
cc5ae49bae10abcb02040a20e63ef26b  tecla-50.0.tar.xz  https://download.gnome.org/sources/tecla/50/tecla-50.0.tar.xz
7504f9c694d12e3cfe1e9e358f84c21f  ibus-1.5.34.tar.gz  https://github.com/ibus/ibus/archive/1.5.34/ibus-1.5.34.tar.gz
aa35d214bbc24b3b8d07b96bb9db7dca  UCD.zip  https://www.unicode.org/Public/17.0.0/ucd/UCD.zip
47918b0fd914e9d90b34f1e3ab783962  gnome-control-center-50.4.tar.xz  https://download.gnome.org/sources/gnome-control-center/50/gnome-control-center-50.4.tar.xz
16e91f37bb05f67c684f3582380f86a1  mutter-50.4.tar.xz  https://download.gnome.org/sources/mutter/50/mutter-50.4.tar.xz
4ab5141867b8639e793aa66fb38dc066  gnome-shell-50.4.tar.xz  https://download.gnome.org/sources/gnome-shell/50/gnome-shell-50.4.tar.xz
35110b2026bef25499272e8dd8c64ea2  gnome-shell-extensions-50.3.tar.xz  https://download.gnome.org/sources/gnome-shell-extensions/50/gnome-shell-extensions-50.3.tar.xz
0c02fd88e93b89b8cf09f80637356ca8  gnome-session-50.1.tar.xz  https://download.gnome.org/sources/gnome-session/50/gnome-session-50.1.tar.xz
6c8dbfcefcc5dbab6605cc6f0df1ba62  gnome-tweaks-49.0.tar.xz  https://download.gnome.org/sources/gnome-tweaks/49/gnome-tweaks-49.0.tar.xz
d629c3a0542d3a7403259e6a695cc477  gnome-user-docs-50.4.tar.xz  https://download.gnome.org/sources/gnome-user-docs/50/gnome-user-docs-50.4.tar.xz
c6a34efa877d8b37a3dbc3cde60b9dd5  yelp-49.2.tar.xz  https://download.gnome.org/sources/yelp/49/yelp-49.2.tar.xz
b6cc3ad55bf918bc3c32e647ce35a531  gdm-50.2.tar.xz  https://download.gnome.org/sources/gdm/50/gdm-50.2.tar.xz
fed6d01626aa09f320e806d4347d4fe6  gnome-terminal-3.60.0.tar.gz  https://gitlab.gnome.org/GNOME/gnome-terminal/-/archive/3.60.0/gnome-terminal-3.60.0.tar.gz
EOF
mirror=https://ftp.osuosl.org/pub/blfs/13.1
missing=
while read -r md5 file url; do
  if [ -e "$file" ] && echo "$md5  $file" | md5sum -c --status; then continue; fi
  first=${file:0:1}
  for from in "$url" "$mirror/${first,,}/$file"; do
    rm -f "$file.part"
    if wget -nv -O "$file.part" "$from" && echo "$md5  $file.part" | md5sum -c --status; then
      mv -v "$file.part" "$file"
      continue 2
    fi
    size=$(stat -c %s "$file.part" 2>/dev/null || echo 0)
    title=$(grep -aom1 '<title>[^<]*' "$file.part" 2>/dev/null | cut -c8- || true)
    echo "not the file the book means: $from ($size bytes${title:+, a page titled \"$title\"})"
  done
  rm -f "$file.part" "$file"
  missing="$missing $file"
done < md5sums.stage8
[ -z "$missing" ] || { echo "could not get:$missing"; exit 1; }
cut -d' ' -f1-3 md5sums.stage8 | md5sum -c
