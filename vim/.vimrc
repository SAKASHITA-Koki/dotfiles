" ============================================================
" Options
" ============================================================

" General
" ------------------------------------------------------------
set nocompatible
set belloff=all
set noerrorbells
set nobomb


" Directories, Files
" ------------------------------------------------------------
set noautochdir
set autoread
set noautowrite

set nofileignorecase

" set directory=$XDG_STATE_HOME/vim/swap/
" set backupdir=$XDG_STATE_HOME/vim/backup/
" set undodir=$XDG_STATE_HOME/vim/undo/
set noswapfile
set nobackup
set noundofile


" Buffers
" ------------------------------------------------------------
set hidden


" Characters
" ------------------------------------------------------------
set encoding=utf-8
set ambiwidth=double


" Edit
" ------------------------------------------------------------
set preserveindent
set backspace=indent,eol,start
set complete=.,w,b,u,t,i
set completeopt=menu,menuone

set autoindent
set copyindent
set smarttab
set expandtab
set shiftwidth=2
set softtabstop=-1

set ignorecase
set smartcase
set wrapscan
if has("extra_search")
  set incsearch
  set hlsearch
endif


" Appearance
" ------------------------------------------------------------
set background=dark

set laststatus=2
set noshowmode
set cmdheight=1
set showtabline=1

set cursorline
set cursorlineopt=number,line
set number
set numberwidth=5
set ruler
set scrolloff=10

set display=lastline
set wrap
set fillchars=vert:\ ,fold:-,eob:\ ,lastline:@
set listchars=tab:>-,trail:-

" Statusline
set statusline=%#StatusModeNormal#%{StatusModeNormal()}%#StatusModeInsert#%{StatusModeInsert()}%#StatusModeVisual#%{StatusModeVisual()}%#StatusModeVLine#%{StatusModeVLine()}%#StatusModeVBlock#%{StatusModeVBlock()}%#StatusModeReplace#%{StatusModeReplace()}%#StatusModeVReplace#%{StatusModeVReplace()}%#StatusModeCommand#%{StatusModeCommand()}%#StatusModeTerminal#%{StatusModeTerminal()}%*\ %t\ %r%=%7Y\ \ %3p%%%3l:%-3c\ %*

function! StatusModeNormal()
  if mode() ==# "n"
    return "\ \ NORMAL "
  else
    return ""
endfunction
function! StatusModeInsert()
  if mode() ==# "i"
    return "\ \ INSERT "
  else
    return ""
endfunction
function! StatusModeVisual()
  if mode() ==# "v"
    return "\ \ VISUAL "
  else
    return ""
endfunction
function! StatusModeVLine()
  if mode() ==# "V"
    return "\ \ V-LINE "
  else
    return ""
endfunction
function! StatusModeVBlock()
  if mode() ==# "^V"
    return "\ \ V-BLOCK "
  else
    return ""
endfunction
function! StatusModeReplace()
  if mode() ==# "R"
    return "\ \ REPLACE "
  else
    return ""
endfunction
function! StatusModeVReplace()
  if mode() ==# "Rv"
    return "\ \ V-REPLACE "
  else
    return ""
endfunction
function! StatusModeCommand()
  if mode() ==# "c"
    return "\ \ COMMAND "
  else
    return ""
endfunction
function! StatusModeTerminal()
  if mode() ==# "t"
    return "\ \ TERMINAL "
  else
    return ""
endfunction

function! StatusModeHighlight()
  return "StatusModeNormal"
endfunction

highlight StatusModeNormal cterm=bold ctermfg=black ctermbg=gray
highlight StatusModeInsert cterm=bold ctermfg=black ctermbg=blue
highlight StatusModeVisual cterm=bold ctermfg=black ctermbg=green
highlight StatusModeVLine cterm=bold ctermfg=black ctermbg=green
highlight StatusModeVBlock cterm=bold ctermfg=black ctermbg=green
highlight StatusModeReplace cterm=bold ctermfg=black ctermbg=red
highlight StatusModeVReplace cterm=bold ctermfg=black ctermbg=red
highlight StatusModeCommand cterm=bold ctermfg=black ctermbg=white
highlight StatusModeTerminal cterm=bold ctermfg=black ctermbg=white


" ============================================================
" Keymaps
" ============================================================

" Normal
" ------------------------------------------------------------
nnoremap <silent> j gj
nnoremap <silent> k gk
nnoremap <silent> H ^
nnoremap <silent> J <C-d>
nnoremap <silent> K <C-u>
nnoremap <silent> L $
nnoremap U <C-r>

nnoremap sh <C-w>h
nnoremap sj <C-w>j
nnoremap sk <C-w>k
nnoremap sl <C-w>l
nnoremap sH <C-w>H
nnoremap sJ <C-w>J
nnoremap sK <C-w>K
nnoremap sL <C-w>L
nnoremap SH <C-w>H<C-w>l
nnoremap SJ <C-w>J<C-w>k
nnoremap SK <C-w>K<C-w>j
nnoremap SL <C-w>L<C-w>h

nnoremap <C-b> :bnext<CR>
nnoremap <C-S-b> :bprevious<CR>
nnoremap <C-t> :tabnext<CR>
nnoremap <C-S-t> :tabprevious<CR>

nnoremap + <C-a>
nnoremap - <C-x>

nnoremap <silent> * :let @/ = "\<" . expand("<cword>") . "\>"<CR>:set hlsearch<CR>
nnoremap g* *''cgn
nnoremap <silent> <C-j> "zdd"zp
nnoremap <silent> <C-k> "zdd<UP>"zP
nnoremap <silent> ,, <ESC>:call ToggleLineEndChar(",")<CR>i
nnoremap <silent> ;; <ESC>:call ToggleLineEndChar(";")<CR>i
nnoremap x "_x

nnoremap <silent> <C-s> :w<CR>

nnoremap q: :q
nnoremap q? :q
nnoremap q/ :q


" Insert
" ------------------------------------------------------------
inoremap jj <ESC>

inoremap <C-h> <ESC>^i
inoremap <C-j> <ESC>o
inoremap <C-k> <ESC>O
inoremap <C-l> <ESC>A

inoremap ( ()<LEFT>
inoremap { {}<LEFT>
inoremap [ []<LEFT>
inoremap ) <ESC>:call InsertOrEscape(")")<CR>
inoremap } <ESC>:call InsertOrEscape("}")<CR>
inoremap ] <ESC>:call InsertOrEscape("]")<CR>
inoremap ' <ESC>:call Insert2CharsOrEscape("'")<CR>
inoremap " <ESC>:call Insert2CharsOrEscape('"')<CR>
inoremap ` <ESC>:call Insert2CharsOrEscape("`")<CR>
inoremap <silent> <CR> <ESC>:call SmartEnter()<CR>
inoremap <silent> <BS> <ESC>:call SmartBackspace()<CR>
inoremap <silent> ,, <ESC>:call ToggleLineEndChar(",")<CR>
inoremap <silent> ;; <ESC>:call ToggleLineEndChar(";")<CR>
inoremap <expr><TAB> SmartTab()
inoremap <expr><S-TAB> pumvisible() ? "\<c-p>" : "\<c-d>"

inoremap <silent> <C-p> <ESC>p`]a
inoremap <silent> <C-S-p> <ESC>P`[i


" Visual
" ------------------------------------------------------------
vnoremap v <C-v>
vnoremap <C-j> "zx"zp`[V`]
vnoremap <C-k> "zx<UP>"zP`[V`]


" Operator pending
" ------------------------------------------------------------
onoremap H ^
onoremap L $



" ============================================================
" Functions
" ============================================================


function! ToggleLineEndChar(char)
  let l:current_pos = getpos(".")
  let l:line = getline(".")
  if l:line =~# a:char . "$"
    call setline(".", substitute(l:line, a:char . "$", "", ""))
  else
    call setline(".", l:line . a:char)
  endif
  call setpos(".", l:current_pos)
endfunction


function! InsertOrEscape(char)
  let l:line = getline(".")
  let l:column = col(".")
  let l:right_char = line[column]
  if l:right_char ==# a:char
    execute "normal! l"
  else
    execute "normal! a" . a:char
  endif
  if col(".") == len(getline("."))
    startinsert!
  else
    execute "normal! l"
    startinsert
  endif
endfunction


function! Insert2CharsOrEscape(char)
  let l:line = getline(".")
  if len(l:line) == 0
    execute "normal! i" . a:char . a:char
    startinsert
    return
  endif

  let l:column = col(".")
  let l:line_length = len(line)
  let l:right_char = line[column >= line_length ? line_length - 1 : column]

  if a:char ==# l:right_char
    execute "normal! l"
    if col(".") == len(getline("."))
      startinsert!
    else
      execute "normal! l"
      startinsert
    endif
  else
    if l:column == 1
      execute "normal! i" . a:char . a:char
      startinsert
    else
      execute "normal! a" . a:char . a:char
      startinsert
    endif
  endif
endfunction


function! GetIndentLevelForLine(line_number)
  let l:line = getline(a:line_number)
  if &expandtab
    let l:leading_spaces = matchstr(l:line, "^ *")
    let l:spaces = len(l:leading_spaces)
    return l:spaces / (&softtabstop > 0 ? &softtabstop : &shiftwidth)
  else
    let l:leading_tabs = matchstr(l:line, "^	*")
    return len(l:leading_tabs)
  endif
endfunction


function! GenerateIndentString(indent_level)
  if a:indent_level == 0
    return ""
  elseif &expandtab
    let l:softtab = (&softtabstop > 0 ? &softtabstop : &shiftwidth)
    return repeat(" ", a:indent_level * l:softtab)
  else
    return repeat("\t", a:indent_level)
  endif
endfunction


function! SmartEnter()
  let l:line_number = line(".")
  let l:line = getline(line_number)
  let l:col = col(".")
  let l:indent_level = GetIndentLevelForLine(line_number)
  let l:text = strpart(l:line, l:col)
  let l:open_close_pairs = { "(":")", "{":"}", "[":"]" }
  for [l:open, l:close] in items(l:open_close_pairs)
    if l:line[l:col - 1] ==# l:open && l:line[l:col] ==# l:close
      call setline(line_number, strpart(l:line, 0, l:col))
      call append(line_number, GenerateIndentString(indent_level+1))
      call append(line_number+1, GenerateIndentString(indent_level) . text)
      call cursor(line_number+1, 0)
      startinsert!
      return
    endif
  endfor
  execute "normal! a\<CR>"
  startinsert
endfunction


function! SmartBackspace()
  let l:column = col(".")
  let l:line = getline(".")
  let l:text = strpart(line, column-1, 2)
  if text ==# "()" || text ==# "{}" || text ==# "[]" || text ==# '""' || text ==# "''" || text ==# "``"
    execute "normal! la\<BS>\<BS>"
  else
    execute "normal! a\<BS>"
  endif
  if col(".") == len(getline("."))
    startinsert!
  else
    call cursor(line("."), col(".")+1)
    startinsert
  endif
endfunction


function! SmartTab()
  if pumvisible()
    return "\<C-n>"
  endif
  let l:column = col(".") - 1
  if l:column < 0 || getline(".")[l:column-1] !~ '\k'
    return "\<TAB>"
  else
    return "\<C-n>"
  endif
endfunction


function! SetScrollOff()
  let l:winid = win_getid()
  let l:height = winheight(l:winid)
  let l:scrolloff = (l:height - 2) / 3
  execute "setlocal scrolloff=" . scrolloff
endfunction



" ============================================================
" Autocmd
" ============================================================


augroup MyGroup
  autocmd!

  autocmd VimResized,WinEnter,WinResized,BufEnter * call SetScrollOff()

augroup END



" ============================================================
" Abbreviation
" ============================================================


cabbrev ss "sp <BAR> term"
cabbrev vv "vsp <BAR> term"



" ============================================================
" Colorshceme
" ============================================================

syntax on

highlight CursorLine term=NONE cterm=NONE
highlight LineNr term=NONE cterm=NONE ctermfg=darkgray
highlight CursorLineNr term=bold cterm=bold ctermfg=lightgray
highlight VertSplit term=NONE cterm=NONE ctermbg=black
highlight EndOfBuffer term=NONE cterm=NONE ctermfg=darkgray
highlight StatusLine term=NONE cterm=NONE ctermfg=lightgray
highlight StatusLineNC term=NONE cterm=NONE ctermfg=darkgray
highlight TabLine term=NONE cterm=NONE ctermfg=darkgray ctermbg=NONE
highlight TabLineSel term=bold cterm=bold ctermfg=white ctermbg=NONE
highlight TabLineFill term=NONE cterm=NONE ctermfg=black ctermbg=NONE
highlight Pmenu ctermbg=black ctermfg=lightgray
highlight PmenuSel cterm=bold ctermbg=darkgray ctermfg=lightgray
