call plug#begin(has('nvim') ? stdpath('data') . '/plugged' : '~/.vim/plugged')

Plug 'arcticicestudio/nord-vim'
Plug 'joshdick/onedark.vim'
Plug 'kaicataldo/material.vim'
Plug 'folke/tokyonight.nvim'

" Plug 'mg979/vim-visual-multi', {'branch': 'master'}
Plug 'tpope/vim-commentary'
" Plug 'neoclide/coc.nvim', {'branch': 'release'}
" Plug 'davidhalter/jedi-vim'
Plug 'hoob3rt/lualine.nvim'
Plug 'machakann/vim-highlightedyank'
" Plug 'sheerun/vim-polyglot'
Plug 'lukas-reineke/indent-blankline.nvim'
Plug 'ntpeters/vim-better-whitespace'
Plug 'vim-scripts/matchit.zip'
" Plug 'vim-syntastic/syntastic'
" Plug 'airblade/vim-gitgutter'
Plug 'rrethy/vim-hexokinase', { 'do': 'make hexokinase' }
Plug 'tpope/vim-surround'
Plug 'airblade/vim-matchquote'
Plug 'karb94/neoscroll.nvim'
Plug 'kyazdani42/nvim-web-devicons'
" Plug 'romgrk/barbar.nvim'
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'
" Plug 'AndrewRadev/tagalong.vim'
Plug 'tpope/vim-eunuch'
Plug 'dstein64/nvim-scrollview'
Plug 'alvan/vim-closetag'
" Plug 'psf/black', { 'branch': 'stable' }
Plug 'akinsho/toggleterm.nvim'
" Plug 'tversteeg/registers.nvim', { 'branch': 'main' } " Deleted?
"Plug 'prettier/vim-prettier'
Plug 'mattn/emmet-vim'
Plug 'rbgrouleff/bclose.vim'
Plug 'francoiscabrol/ranger.vim'
Plug 'junegunn/fzf.vim'
Plug 'rust-lang/rust.vim'
Plug 'elkowar/yuck.vim'
" Plug 'luochen1990/rainbow'
Plug 'wellle/targets.vim'
Plug 'easymotion/vim-easymotion'
Plug 'glacambre/firenvim', { 'do': { _ -> firenvim#install(0) } }
Plug 'neovim/nvim-lspconfig'
Plug 'saghen/blink.cmp', { 'tag': 'v1.*' }

call plug#end()
