" Google VM specific Vim settings (guarded so non-Google machines stay clean).

if filereadable('/usr/share/vim/google/google.vim')
  source /usr/share/vim/google/google.vim
  if exists(':Glug')
    Glug youcompleteme-google
  endif
endif

if executable('/google/bin/releases/cider/ciderlsp/ciderlsp')
  let g:ycm_language_server = [
    \ {
    \   'name': 'ciderlsp',
    \   'cmdline': ['/google/bin/releases/cider/ciderlsp/ciderlsp', '--noforward_sync_responses'],
    \   'filetypes': ['java', 'kotlin', 'cpp']
    \ },
  \ ]
endif
