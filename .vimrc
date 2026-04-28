" Отключение интеграцие с Vi
set nocompatible

" Кодировка UTF-8
set encoding=utf8

" Подсвечивать найденный паттерн
set hlsearch

" Интерактивный поиск
set incsearch

" Показывать номера строк
set number

" Относительные номера строк
set relativenumber

" Подсветка синтаксиса
syntax on

" Таймаут 
"set ttimeoutlen=10

" Отключени базового отображения режимов vim
set noshowmode

" Использовать системный буфер обмена
set clipboard=unnamedplus

call plug#begin("~/.vim/plugged")
Plug 'lambdalisue/fern.vim'
Plug 'preservim/nerdcommenter'
Plug 'ryanoasis/vim-devicons'
Plug 'itchyny/lightline.vim'
Plug 'her/synicons.vim'
Plug 'neoclide/coc.nvim'
call plug#end()

" Автоматическое открытие NERDTree
autocmd StdinReadPre * let s:std_in=1
autocmd VimEnter * :Fern . -drawer | wincmd p

set laststatus=2
" Включить/выключить NERDTree при нажатии \n
nnoremap <F3> ::Fern . -drawer<CR>
" Юникодные иконки папок (Работает только с плагином vim-devicons
let g:WebDevIconsUnicodeDecorateFolderNodes = 1
" Показывает количество строк в файлах
let g:NERDTreeFileLines = 1
" Показывать скрытые файлы и папки
let g:fern#default_hidden = 1 
" Закрыть vim, если единственная вкладка - это NERDTree
autocmd BufEnter * if winnr('$') == 1 && &filetype ==# 'fern' | quit | endif

" NERDTREE
" Цвет иконок
autocmd FileType nerdtree highlight! link NERDTreeFlags DevIconDefault
" директории
highlight NERDTreeDir        guifg=#ffffff ctermfg=15
highlight NERDTreeOpenable  guifg=#ffffff ctermfg=15
highlight NERDTreeClosable  guifg=#ffffff ctermfg=15
" файлы
highlight NERDTreeFile      guifg=#ffffff ctermfg=15
highlight NERDTreeExecFile  guifg=#ffffff ctermfg=15
" символы
highlight NERDTreeCWD       guifg=#ffffff ctermfg=15
highlight NERDTreeUp        guifg=#ffffff ctermfg=15
highlight NERDTreeHelp      guifg=#ffffff ctermfg=15
autocmd FileType nerdtree highlight NERDTreeClosable guifg=#FFFFFF ctermfg=white
autocmd FileType nerdtree highlight NERDTreeOpenable guifg=#FFFFFF ctermfg=white
autocmd FileType nerdtree highlight NERDTreeDirSlash guifg=#FFFFFF ctermfg=white

" LIGHTLINE
let g:lightline = {
      \ 'colorscheme': 'white',
      \ }

" VIM
" Цвет выделения 
highlight Visual ctermbg=White ctermfg=Black cterm=NONE
" Номера строк
hi LineNr ctermfg=White ctermbg=Black
" Oтносительные номера строк
hi CursorLineNr ctermfg=White ctermbg=Black cterm=NONE
hi MatchParen cterm=NONE ctermbg=white ctermfg=black

" Подсказки 
hi CocMenuSel ctermfg=white ctermbg=black 
hi CocMenu ctermfg=white ctermbg=black 
hi CocFloating ctermfg=black ctermbg=white
hi CocFloatBorder ctermfg=white ctermbg = black
hi CocFloatDividingLine ctermfg=black 
hi CocFloatActive ctermfg=white ctermbg=black
hi CocFloatShadow ctermfg=white ctermbg=black
hi CocSymbolText ctermfg=white

