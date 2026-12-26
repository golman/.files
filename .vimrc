set nocompatible            " disable compatibility to old-time vi
set showmatch               " show matching
set hlsearch                " highlight search
set incsearch               " incremental search
set ignorecase              " case insensitive
set smartcase               " override ignorecase if search has uppercase
set autoindent              " indent a new line the same amount as the line just typed
set expandtab               " converts tabs to white space
set tabstop=2               " number of columns occupied by a tab
set softtabstop=2           " see multiple spaces as tabstops so <BS> does the right thing
set shiftwidth=2            " width for autoindents
set number                  " add line numbers
set relativenumber          " relative numbers
set wildmode=longest,list   " get bash-like tab completions
set cc=80                   " set an 80 column border for good coding style
set nowrap                  " nowrap
set noswapfile              " disable creating swap file
" Keep backups and persistent undo out of the working tree
call mkdir(expand('~/.cache/vim/undo'), 'p')
set backupdir=~/.cache/vim//
set undodir=~/.cache/vim/undo//
set undofile
set completeopt=noinsert,menuone,noselect
set cursorline              " highlight current cursorline
" set mouse=v                 " middle-click paste with
" set mouse=a                 " enable mouse click
set clipboard=unnamedplus   " using system clipboard
filetype plugin indent on   " allow auto-indenting depending on file type
syntax on                   " syntax highlighting
set spell                   " enable spell check (may need to download language package)
