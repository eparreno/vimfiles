call plug#begin()
" Common plugins
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-endwise'
Plug 'preservim/nerdtree'
Plug 'airblade/vim-gitgutter'
Plug 'ton/vim-bufsurf'
Plug 'Vimjas/vim-python-pep8-indent'

" Theme plugins
Plug 'armannikoyan/rusty'
if has('nvim')
  Plug 'catppuccin/nvim', { 'as': 'catppuccin' }
  Plug 'rebelot/kanagawa.nvim'
endif

Plug 'dense-analysis/ale'
" Set this variable to 1 to fix files when you save them.
let g:ale_fix_on_save = 1
let g:ale_lsp_suggestions = 1
let g:ale_linters = {'python': 'all'}
let g:ale_fixers = {'python': ['isort', 'yapf', 'remove_trailing_lines', 'trim_whitespace']}
let g:ale_go_gofmt_options = '-s'
let g:ale_completion_enabled = 1
let g:ale_echo_msg_error_str = 'E'
let g:ale_echo_msg_warning_str = 'W'
let g:ale_echo_msg_format = '[%linter%] [%severity%] %code: %%s'
let g:ale_python_pylint_options = "--init-hook='import sys; sys.path.append(\".\")'"

Plug 'itchyny/lightline.vim'
let g:lightline = {
      \ 'colorscheme': 'wombat',
      \ 'component_function': {
      \   'filename': 'LightLineFilename'
      \ },
      \ 'active': {
      \   'right': [ [ 'lineinfo' ], ['percent'], [ 'fileformat', 'fileencoding', 'filetype' ] ]
      \ }
      \}

" Show filename in the status bar
function! LightLineFilename()
  return expand('%#')
endfunction

Plug 'christoomey/vim-tmux-navigator'
Plug 'Townk/vim-autoclose'
Plug 'vim-ruby/vim-ruby'
Plug 'ervandew/supertab'
Plug 'pangloss/vim-javascript'
Plug 'slim-template/vim-slim'

let g:AutoClosePairs_add = "|"

Plug 'leafgarland/typescript-vim'
let g:typescript_indent_disable = 1

Plug 'ngmy/vim-rubocop'
let g:vimrubocop_config = '.rubocop.yml'

Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" Initialize plugin system
" - Automatically executes `filetype plugin indent on` and `syntax enable`.
call plug#end()
