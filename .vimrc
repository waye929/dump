" Disable compatibility with vi which can cause unexpected issues.
set nocompatible

" Enable type file detection. Vim will be able to try to detect the type of file in use.
filetype on

" Enable plugins and load plugin for the detected file type.
filetype plugin on

" Load an indent file for the detected file type.
filetype indent on

" Turn syntax highlighting on.
syntax on

" Add numbers to each line on the left-hand side.
set number

" highlight search results (:noh to remove highlight).
set hlsearch

" While searching though a file incrementally highlight matching characters as you type.
set incsearch

" Ignore capital letters during search.
set ignorecase

" Override the ignorecase option if searching for capital letters.
" This will allow you to search specifically for capital letters.
set smartcase

" Show partial command you type in the last line of the screen.
set showcmd

" Show the mode you are on the last line.
set showmode

" Show matching words during a search.
set showmatch

" Set the commands to save in history default number is 20.
set history=1000

" Terminal settings
let $NVIM_TUI_ENABLE_CURSOR_SHAPE=1
set termguicolors
set noerrorbells

" allow backspace on prevously inserted text
set backspace=indent,eol,start

" Insert cursor line.
autocmd InsertEnter * set cursorline
autocmd InsertLeave * set nocursorline

" Insert cursor column highlight.
" autocmd InsertEnter * set cursorcolumn
" autocmd InsertLeave * set nocursorcolumn

" Change cursor when in insert mode.
let &t_SI = "\e[6 q"
let &t_EI = "\e[2 q"

" mouse support.
set mouse=a

" Tab settings.
set tabstop=4 softtabstop=0 shiftwidth=4 expandtab
set nowrap
set switchbuf+=usetab,newtab

" Show trailing spaces.
set listchars=eol:$,tab:>-,trail:~,extends:>,precedes:<
set list

" Use fzf for search
set rtp+=/usr/local/opt/fzf

" Highlight cursor line underneath the cursor vertically.
" set cursorcolumn

" Copy/Paste functionality
function! ClipboardYank()
  call system('pbcopy', @@)
endfunction
function! ClipboardPaste()
  let @@ = system('pbpaste')
endfunction
vnoremap <silent> y y:call ClipboardYank()<cr>
vnoremap <silent> d d:call ClipboardYank()<cr>
nnoremap <silent> p :call ClipboardPaste()<cr>p

" Make `jj` and `jk` throw you into normal mode.
inoremap jj <esc>
inoremap jk <esc>

" Map leader keys.
let mapleader = ","
let maplocalleader = ","

" Enable auto completion menu after pressing TAB.
set wildmenu

" Make wildmenu behave like similar to Bash completion.
set wildmode=list:longest

" There are certain files that we would never want to edit with Vim.
" Wildmenu will ignore files with these extensions.
set wildignore=*.docx,*.jpg,*.png,*.gif,*.pdf,*.pyc,*.exe,*.flv,*.img,*.xlsx

call plug#begin()

" List your plugins here.
" Color Schemes.
Plug 'dracula/vim', { 'as': 'dracula' }
Plug 'tomasr/molokai'
Plug 'morhetz/gruvbox'
Plug 'franbach/miramare'
Plug 'sainnhe/everforest'
Plug 'altercation/vim-colors-solarized', { 'as': 'solarized' }
Plug 'sainnhe/edge'
Plug 'sainnhe/gruvbox-material'
Plug 'gmoe/vim-espresso', { 'as': 'espresso' }

" Airline plugin.
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

" Commenting hot keys.
" <LeaderKey> c c -> comment selection
" <LeaderKey> c space -> toggle comment status of selection
Plug 'scrooloose/nerdcommenter'
Plug 'ervandew/supertab'

" Searching
" ':FZF' starts fuzzy search.
" :FZF -> open search
"   ENTER -> Open file in current tab
"   CTRL-T -> Open file in new tab
"   CTRL-V -> Open file in vew verticle split
Plug 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
Plug 'eugen0329/vim-esearch'

" File Viewer.
" :m -> brings up nerdtree menu
" t (on file) -> open in new tab
" s (on file) -> open split tab
" Ctrl-W 'Arrow Keys' change tab
"Plug 'scrooloose/nerdtree'
"Plug 'jistr/vim-nerdtree-tabs'

" auto close quotes and brackets.
" Plug 'Raimondi/delimitMate'

" RUST
"Plug 'rust-lang/rust.vim'

" Web
Plug 'othree/html5.vim'

" Node
Plug 'pangloss/vim-javascript'
Plug 'moll/vim-node'

" Typescript
Plug 'leafgarland/typescript-vim'

" Writting
Plug 'reedes/vim-pencil'
Plug 'junegunn/goyo.vim'
Plug 'junegunn/limelight.vim'
Plug 'JamshedVesuna/vim-markdown-preview'

" git
Plug 'jreybert/vimagit'
Plug 'zivyangll/git-blame.vim'

" Claud ai
" https://github.com/pasky/claude.vim
" https://claude.ai/
Plug 'pasky/claude.vim'

call plug#end()
"
" Setup nerdtree.
"autocmd StdinReadPre * let s:std_in=1
"autocmd VimEnter * if argc() == 0 && !exists("s:std_in") | NERDTree | endif
"autocmd BufWinEnter * NERDTreeMirror
"autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif
"map <C-n> :NERDTreeToggle<CR>
"let NERDTreeShowHidden=1

" newrw (file viewer) setup.
let g:netrw_banner = 0
let g:netrw_liststyle = 3
"let g:netrw_browse_split = 4
"let g:netrw_altv = 1
"let g:netrw_winsize = 12
"augroup ProjectDrawer
  "autocmd!
  "autocmd VimEnter * :Vexplore
"augroup END
map <C-n> :Explore<CR>

" git blame
nnoremap <Leader>b :<C-u>call gitblame#echo()<CR>

" FZF Config
let $FZF_DEFAULT_COMMAND = 'ag --hidden --ignore .git -l -g ""'

" Color theme settings.
colorscheme gruvbox-material
set background=dark
let g:gruvbox_italic=1
let g:gruvbox_material_better_performance = 1
let g:gruvbox_material_background = 'soft'
let g:gruvbox_material_foreground = 'material'

" Goyo & Limelight
map <C-g> :Goyo <bar> Limelight!!<CR>

function! s:goyo_enter()
  PencilHard
  set spell
endfunction

function! s:goyo_leave()
  PencilOff
  set nospell
endfunction

autocmd! User GoyoEnter nested call <SID>goyo_enter()
autocmd! User GoyoLeave nested call <SID>goyo_leave()

" Claude Code - auto PencilHard + spell when opened from Claude Code
if $CLAUDE_CODE == '1'
  autocmd VimEnter * PencilHard | set spell
endif

" air-line settings
let g:airline_theme='edge'
let g:airline_powerline_fonts = 1

if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif

" unicode symbols
let g:airline_left_sep = '»'
let g:airline_left_sep = '▶'
let g:airline_right_sep = '«'
let g:airline_right_sep = '◀'
let g:airline_symbols.linenr = '␊'
let g:airline_symbols.linenr = '␤'
let g:airline_symbols.linenr = '¶'
let g:airline_symbols.branch = '⎇'
let g:airline_symbols.paste = 'ρ'
let g:airline_symbols.paste = 'Þ'
let g:airline_symbols.paste = '∥'
let g:airline_symbols.whitespace = 'Ξ'

" airline symbols
let g:airline_left_sep = ''
let g:airline_left_alt_sep = ''
let g:airline_right_sep = ''
let g:airline_right_alt_sep = ''
let g:airline_symbols.branch = ''
let g:airline_symbols.readonly = ''
let g:airline_symbols.linenr = ''

" spell check highlight
hi clear SpellBad
hi SpellBad cterm=underline

" Agent prompt template commands
command! Spec execute 'read ~/.vim/templates/ai-ready-spec-template.md'
cnoreabbrev <expr> spec ((getcmdtype() ==# ':' && getcmdline() ==# 'spec') ? 'Spec' : 'spec')

command! Planx execute 'read ~/.vim/templates/implementation-plan-template.md'
cnoreabbrev <expr> planx ((getcmdtype() ==# ':' && getcmdline() ==# 'planx') ? 'Planx' : 'planx')

command! Planc execute 'read ~/.vim/templates/implementation-plan-template-claude.md'
cnoreabbrev <expr> planc ((getcmdtype() ==# ':' && getcmdline() ==# 'planc') ? 'Planc' : 'planc')

command! Impx execute 'read ~/.vim/templates/implement-milestone-template.md'
cnoreabbrev <expr> impx ((getcmdtype() ==# ':' && getcmdline() ==# 'impx') ? 'Impx' : 'impx')

command! Impc execute 'read ~/.vim/templates/implement-milestone-template-claude.md'
cnoreabbrev <expr> impc ((getcmdtype() ==# ':' && getcmdline() ==# 'impc') ? 'Impc' : 'impc')

function! ConvertJsonToJs()
    " Remove quotes from object keys
    silent! %s/"\([^"]*\)":/\1:/g
    " Convert string values from double to single quotes
    silent! %s/:\s*"\([^"]*\)"/: '\1'/g
    " Handle array elements (with error suppression)
    silent! %s/\[\s*"\([^"]*\)"/[ '\1'/g
    silent! %s/,\s*"\([^"]*\)"/, '\1'/g
    " Handle indented array elements (common in formatted JSON)
    silent! %s/^\s*"\([^"]*\)"$/        '\1'/g
    " Handle nested quotes in HTML strings (optional - be careful with this)
    silent! %s/\\"/"/g
endfunction
command! ConvertJsonToJs call ConvertJsonToJs()
