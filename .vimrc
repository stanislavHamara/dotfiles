" Minimal vim for git commits and quick edits (Cursor is the daily editor).
source $VIMRUNTIME/defaults.vim

set title
set number
set nowrap
set colorcolumn=120

set encoding=utf-8
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set autoindent
set showmatch

if has("clipboard")
  set clipboard^=unnamed,unnamedplus
endif

set hlsearch
set ignorecase smartcase
nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

set hidden

if has("autocmd")
  augroup gitCommitMessage
    autocmd!
    autocmd BufReadPost COMMIT_EDITMSG
      \ exe "normal! gg"
  augroup END
endif
