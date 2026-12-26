" Personal Vim configuration extracted from xianshuli/vimrc.
" Loaded after official amix/vimrc runtime files (~/.vim_runtime/vimrcs/*.vim).

syntax enable
set background=dark
colorscheme desert

" Avoid E11: Invalid in command-line window when opening q: in Normal mode.
" (basic.vim defines `au FocusGained,BufEnter * checktime` without an augroup.)
autocmd! FocusGained,BufEnter *
au FocusGained,BufEnter * silent! checktime

" Tab completion: insert tab at beginning of line, complete otherwise.
set wildmode=list:longest,list:full
function! InsertTabWrapper()
  let col = col('.') - 1
  if !col || getline('.')[col - 1] !~ '\k'
    return "\<tab>"
  else
    return "\<c-p>"
  endif
endfunction
inoremap <Tab> <c-r>=InsertTabWrapper()<cr>
inoremap <S-Tab> <c-n>

" ctrl + a to select all (useful with ctrl + c or ctrl + x).
nnoremap <C-a> ggVG

" ctrl + x to cut to macOS clipboard.
if has('macunix')
  vmap <C-x> :!pbcopy<CR>
endif

set number
" Use Space key to highlight current word in current file.
nnoremap <space> :let @/='\<<C-R>=expand("<cword>")<CR>\>'<CR>:set hls<CR>
" Remove included files from vim auto-complete search source.
setlocal complete-=i
setglobal complete-=i
" Disable persistent undo.
set noundofile

map <F5> :!find ./ -name '*.c' -o -name '*.h' -o -name '*.gcl' -o -name '*.cc' -o -name '*.hh' -o -name '*.proto' > ./cscope.files;
      \cscope -i ./cscope.files -bq<CR>
      \:cs reset<CR><CR>

" Avoid `Press ENTER or type command to continue` on long filenames in ctrlp.
set cmdheight=2

" Mark tabs with » and trailing whitespace with °.
set list listchars=tab:»\ ,trail:°

set expandtab
set shiftwidth=2
set softtabstop=2
set tabstop=2
set splitright
autocmd FileType c,cpp setlocal commentstring=//\ %s

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Plugin overrides (extracted from vimrcs/plugins_config.vim)
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" MRU
map <leader>f :CtrlPMRUFiles<CR>

" CtrlP (ctrl+s instead of ctrl+f due to Karabiner mapping)
let g:ctrlp_map = '<C-s>'
silent! unmap <leader>j
map <leader>ct :CtrlP<cr>
let g:ctrlp_max_files = 0
if executable('rg')
  set grepprg=rg\ --hidden\ --color=never
  let g:ctrlp_use_caching = 0
  let g:ctrlp_user_command = 'rg --files --hidden --color=never * %s'
endif

" NERDTree
let g:NERDTreeWinSize = 75

" lightline (remove X sign at the end of the tabline)
if exists('g:lightline')
  let g:lightline.tabline = {
        \ 'left': [ [ 'tabs' ] ],
        \ 'right': [ [ '' ] ] }
endif

" YouCompleteMe
let g:ycm_disable_for_files_larger_than_kb = 0
let g:ycm_complete_in_comments = 1
let g:ycm_confirm_extra_conf = 0
let g:ycm_autoclose_preview_window_after_completion = 1
let g:ycm_collect_identifiers_from_comments_and_strings = 1
let g:ycm_goto_buffer_command = 'split'
nnoremap <leader>jd :tab YcmCompleter GoTo<CR>
let g:ycm_key_detailed_diagnostics =
      \ get(g:, 'ycm_key_detailed_diagnostics', '<leader>d')
let g:ycm_always_populate_location_list = 1
nnoremap <leader>jn :lnext<CR>
nnoremap <leader>1 :YcmRestartServer<CR>
nnoremap <leader>2 :YcmShowDetailedDiagnostic<CR>
nnoremap <leader>3 :YcmCompleter FixIt<CR>

" vim-oscyank
let g:oscyank_max_length = 1000000
vmap <C-c> :OSCYank<CR>
