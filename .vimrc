" Managed by dotfiles repo (uses official amix/vimrc in ~/.vim_runtime).
" Resolve this file's real directory so it works through symlinks.
let s:dotfiles_dir = fnamemodify(resolve(expand('<sfile>:p')), ':h')

" Disable unused built-in plugins BEFORE pathogen#infect runs in plugins_config.vim.
let g:pathogen_disabled = ['ack', 'bufexplorer', 'goyo', 'zenroom2',
  \ 'open_file_under_cursor', 'vim-snipmate', 'ale', 'vim-expand-region',
  \ 'vim-fugitive', 'vim-indent-object', 'vim-multiple-cursors',
  \ 'vim-yankstack', 'vim-markdown']

set runtimepath+=~/.vim_runtime

source ~/.vim_runtime/vimrcs/basic.vim
source ~/.vim_runtime/vimrcs/filetypes.vim
source ~/.vim_runtime/vimrcs/plugins_config.vim
source ~/.vim_runtime/vimrcs/extended.vim

" Personal overrides extracted from xianshuli/vimrc.
if filereadable(s:dotfiles_dir . '/vim/my_configs.vim')
  execute 'source ' . fnameescape(s:dotfiles_dir . '/vim/my_configs.vim')
endif

" Google VM specific settings (safe no-op on non-Google machines).
if filereadable(s:dotfiles_dir . '/vim/google.vim')
  execute 'source ' . fnameescape(s:dotfiles_dir . '/vim/google.vim')
endif
if filereadable(expand('~/.vimrc_google'))
  source ~/.vimrc_google
endif

" Optional machine-local overrides (not tracked in git).
if filereadable(expand('~/.vimrc.local'))
  source ~/.vimrc.local
endif
