" vimrc
" author: Emili Parreno
" source: https://github.com/eparreno/vimfiles

" Plugins (vim-plug) https://github.com/junegunn/vim-plug
" Automatic installation.
" https://github.com/junegunn/vim-plug/wiki/tips#automatic-installation
if has('nvim')
  let data_dir = stdpath('data') . '/site'
elseif exists('*stdpath')
  let data_dir = stdpath('data')
else
  let data_dir = expand('~/.vim')
endif

if empty(glob(data_dir . '/autoload/plug.vim'))
  if executable('curl')
    silent execute '!curl -fLo ' . shellescape(data_dir . '/autoload/plug.vim') . ' --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
  else
    echohl WarningMsg
    echom 'vim-plug bootstrap skipped: curl not found in PATH'
    echohl None
  endif
endif

source ~/.vim/plugins.vim
source ~/.vim/config.vim
let mapleader = ' '
let maplocalleader = ' '
source ~/.vim/mappings.vim

function! s:TryColorSchemes(list) abort
  for l:name in a:list
    try
      execute 'colorscheme ' . l:name
      return
    catch /^Vim\%((\a\+)\)\=:E185/
    endtry
  endfor
endfunction

if has('nvim')
  call s:TryColorSchemes(['kanagawa', 'rusty', 'nord'])
else
  call s:TryColorSchemes(['rusty', 'nord'])
endif

" Autocommands ------------------------

" Set cursorline. Only for current window
" set cursorline                  " show cursorline
" autocmd VimEnter,WinEnter,BufWinEnter * setlocal cursorline
" autocmd WinLeave * setlocal nocursorline

augroup vimrc_filetypes
  autocmd!
  autocmd BufRead,BufNewFile *.md setlocal textwidth=80
  autocmd BufRead,BufNewFile {Gemfile,Capfile,Rakefile,config.ru} setfiletype ruby
augroup END

" let terminal resize the internal windows
augroup vimrc_layout
  autocmd!
  autocmd VimResized * wincmd =
augroup END

" Local config
if filereadable($HOME . "/.vimrc.local")
    source ~/.vimrc.local
endif
