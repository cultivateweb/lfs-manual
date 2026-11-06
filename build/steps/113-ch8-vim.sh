# --- block 0 ---
echo '#define SYS_VIMRC_FILE "/etc/vimrc"' >> src/feature.h
# --- block 1 ---
./configure --prefix=/usr
# --- block 2 ---
make
# --- block 3: test suite skipped ---
# --- block 4: test suite skipped ---
# --- block 5 ---
make install
# --- block 6 ---
ln -sv vim /usr/bin/vi
for L in  /usr/share/man/{,*/}man1/vim.1; do
    ln -sv vim.1 $(dirname $L)/vi.1
done
# --- block 7 ---
ln -sv ../vim/vim92/doc /usr/share/doc/vim-9.2.1025
# --- block 8 ---
cat > /etc/vimrc << "EOF"
" Begin /etc/vimrc

" Ensure defaults are set before customizing settings, not after
source $VIMRUNTIME/defaults.vim
let skip_defaults_vim=1

set nocompatible
set backspace=2
set mouse=
syntax on
if (&term == "xterm") || (&term == "putty")
  set background=dark
endif

" End /etc/vimrc
EOF
# --- block 9: skipped, optional or not for this setup ---
