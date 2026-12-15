
" display line numbers on the sidebar
set number

" Set tabs to be 4 spaces wide
set tabstop=4
set shiftwidth=4

" Expand tab characters to be spaces.
set expandtab

" Automatically indent code when going to the next line
set autoindent

" highlight search results
set hlsearch

" start search without having to submit
set incsearch

" allow mouse for pasting etc
set mouse=a

" Keep 7 lines visible at the top and bottom of the screen when scrolling
set so=7

" use n and N to center the next search result on the screen
nmap n nzz
nmap N Nzz

" show whitespace
set list
set listchars=tab:>.,trail:.

" Flash on the screen instead of making the bell sound
set noerrorbells
set visualbell


" ============================================
" Plugin Management
" ============================================

call plug#begin('~/.vim/plugged')

Plug 'iamcco/markdown-preview.nvim', { 'do': { -> mkdp#util#install() }, 'for': ['markdown', 'vim-plug'] }

call plug#end()

syntax on
filetype plugin indent on


" ============================================
" Markdown Preview
" ============================================

" Do not automatically open the preview
let g:mkdp_auto_start = 0

" Automatically close the preview when leaving the buffer
let g:mkdp_auto_close = 1

" Enable real-time preview while typing
let g:mkdp_refresh_slow = 0

" Only allow local access to the preview server
let g:mkdp_open_to_the_world = 0

" Toggle Markdown preview with Space + p
autocmd FileType markdown nnoremap <buffer> <Space>p :MarkdownPreviewToggle<CR>


" ============================================
" Markdown Editing
" ============================================

augroup markdown_settings
    autocmd!
    autocmd FileType markdown setlocal wrap
    autocmd FileType markdown setlocal linebreak
    autocmd FileType markdown setlocal nolist
augroup END

