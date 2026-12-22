lua require('plugins-settings')

" -----
" telescope.nvim
nnoremap <C-p> <cmd>Telescope find_files<cr>

" -----
" highlighted yank
" let g:highlightedyank_highlight_duration = 100

" -----
" jedi
" let g:jedi#use_tabs_not_buffers = 1
let g:rainbow_active = 1
" let g:jedi#completions_command = "<C-Space>"
" let g:jedi#environment_path = "/usr/bin/python3"

" let g:airline_theme='one'
let g:onedark_termcolors=256

let g:tokyonight_italic_comments=0
let g:tokyonight_italic_keywords=0

" -----
" better whitespace
" let g:better_whitespace_enabled=1
" let g:strip_whitespace_on_save=1
" let g:better_whitespace_guicolor='darkred'
" let g:strip_whitespace_confirm=0
" let g:strip_whitelines_at_eof=1
" let g:better_whitespace_filetypes_blacklist=[]

" -----
" coc.nvim
" let g:coc_global_extensions = ['coc-pyright', 'coc-pairs', 'coc-json', 'coc-sh', 'coc-tsserver', 'coc-html', 'coc-snippets', 'coc-rust-analyzer']

" inoremap <silent><expr> <TAB>
"       \ pumvisible() ? "\<C-n>" :
"       \ <SID>check_back_space() ? "\<TAB>" :
"       \ coc#refresh()

" inoremap <expr><TAB>  pumvisible() ? "\<C-n>" : "\<TAB>"
" inoremap <expr><S-TAB> pumvisible() ? "\<C-p>" : "\<C-h>"
" inoremap <silent><expr> <c-space> coc#refresh()

" function! s:check_back_space() abort
"   let col = col('.') - 1
"   return !col || getline('.')[col - 1]  =~# '\s'
" endfunction

" inoremap <silent><expr> <TAB>
"       \ pumvisible() ? coc#_select_confirm() :
"       \ coc#expandableOrJumpable() ? "\<C-r>=coc#rpc#request('doKeymap', ['snippets-expand-jump',''])\<CR>" :
"       \ <SID>check_back_space() ? "\<TAB>" :
"       \ coc#refresh()

" function! s:check_back_space() abort
"   let col = col('.') - 1
"   return !col || getline('.')[col - 1]  =~# '\s'
" endfunction

" let g:coc_snippet_next = '<tab>'

" inoremap <silent><expr> <cr> pumvisible() ? coc#_select_confirm()
"                               \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

" nnoremap <silent> K :call <SID>show_documentation()<CR>

" function! s:show_documentation()
"     if (index(['vim','help'], &filetype) >= 0)
"         execute 'h '.expand('<cword>')
"     else
"         call CocAction('doHover')
"     endif
" endfunction

" Highlight the symbol and its references when holding the cursor.
" autocmd CursorHold * silent call CocActionAsync('highlight')

" let b:coc_pairs_disabled = ['<']

" -----
" hexokinase
let g:Hexokinase_highlighters = [ 'virtual' ]

let g:Hexokinase_optInPatterns = [
\     'full_hex',
\     'triple_hex',
\     'rgb',
\     'rgba',
\     'hsl',
\     'hsla',
\     'colour_names'
\ ]

" -----
" vim-closetag

" -----

" registers.nvim
let g:registers_return_symbol = '⏎'
let g:registers_tab_symbol = '·'
let g:registers_space_symbol = "."
let g:registers_delay = 0
let g:registers_register_key_sleep = 0
let g:registers_show_empty_registers = 1
let g:registers_trim_whitespace = 1
let g:registers_hide_only_whitespace = 1 "0 by default, don't show registers filled exclusively with whitespace
let g:registers_window_border = "rounded"
" let g:registers_window_min_height = 10 "3 by default, minimum height of the window when there is the cursor at the bottom
" let g:registers_window_max_width = 20 "100 by default, maximum width of the window
" let g:registers_normal_mode = 0 "1 by default, open the window in normal mode
" let g:registers_paste_in_normal_mode = 1 "0 by default, automatically perform a paste action when selecting a register in normal mode
" let g:registers_visual_mode = 0 "1 by default, open the window in visual mode
" let g:registers_insert_mode = 0 "1 by default, open the window in insert mode
" let g:registers_show = "*+\"" "'*+\"-/_=#%.0123456789abcdefghijklmnopqrstuvwxyz' by default, which registers to show and in what order

" -----
" prettier
let g:prettier#config#tab_width = '4'
let g:prettier#config#use_tabs = 'false'
let g:prettier#config#parser = ''
let g:prettier#config#config_precedence = 'file-override'
let g:prettier#config#prose_wrap = 'preserve'
let g:prettier#config#html_whitespace_sensitivity = 'css'
let g:prettier#config#require_pragma = 'false'
let g:prettier#config#end_of_line = get(g:, 'prettier#config#end_of_line', 'lf')
let g:prettier#autoformat = 1
let g:prettier#autoformat_require_pragma = 0
let g:prettier#exec_cmd_async = 1

" -----
" emmet
let g:user_emmet_mode='a'
let g:user_emmet_install_global = 0
let g:user_emmet_leader_key='<C-Z>'
autocmd FileType html,css EmmetInstall

" -----
" ranger.vim
let g:ranger_map_keys = 0
nnoremap <A-f> :RangerCurrentDirectoryNewTab<CR>
let g:ranger_replace_netrw = 1

" -----
" rainbow
 let g:rainbow_active = 1


" -----
" easymotion
let g:EasyMotion_smartcase = 1

" ',' + [2 chars] -> 2-character easymotion search (similar to vim-sneak)
map , <Plug>(easymotion-s2)

" ',,' + [any chars] + enter -> unlimited character easymotion search
map ,, <Plug>(easymotion-sn)

" ',,,' -> instant vimium-like hints for every word
map ,,, <Plug>(easymotion-bd-w)

hi EasyMotionTarget        guifg=#c678dd guibg=NONE ctermfg=176 ctermbg=NONE gui=bold
hi EasyMotionTarget2First  guifg=#56b6c2 guibg=NONE ctermfg=73  ctermbg=NONE gui=bold
hi EasyMotionTarget2Second guifg=#c678dd guibg=NONE ctermfg=176 ctermbg=NONE gui=bold
hi EasyMotionIncSearch     guifg=#98c379 guibg=NONE ctermfg=114 ctermbg=NONE gui=bold
hi EasyMotionShade         guifg=#5c6370 guibg=NONE ctermfg=241 ctermbg=NONE

" -----
" firenvim
let g:firenvim_config = {
    \ 'globalSettings': { 'alt': 'all' },
    \ 'localSettings': {
        \ '.*': {
            \ 'cmdline': 'neovim',
            \ 'content': 'text',
            \ 'priority': 0,
            \ 'selector': 'textarea',
            \ 'takeover': 'never',
        \ },
        \ 'https?://discord\.com/.*': {
            \ 'cmdline': 'neovim',
            \ 'content': 'text',
            \ 'priority': 1,
            \ 'selector': 'div[role="textbox"]',
            \ 'takeover': 'never',
        \ }
    \ }
\ }

" auto set filetype on leetcode
function! s:DetectLeetcodeFiletype() abort
    let l:raw_lines = getline(1, '$')
    let l:filtered = filter(copy(l:raw_lines), {_, line -> line !~# '^\s*\(#\|//\|/\*\|\*\)'})
    let l:code = join(l:filtered, "\n")
    if l:code =~# 'class Solution:\|def \w\+('
        setlocal filetype=python
    elseif l:code =~# 'class Solution\s*{\|#include\|public:'
        setlocal filetype=cpp
    elseif l:code =~# 'public class Solution\|public \w\+ \w\+('
        setlocal filetype=java
    elseif l:code =~# 'func \w\+('
        setlocal filetype=go
    elseif l:code =~# 'impl Solution\|pub fn '
        setlocal filetype=rust
    elseif l:code =~# ': number\|: string\|: boolean'
        setlocal filetype=typescript
    elseif l:code =~# 'function\s\|var \w\+ = function'
        setlocal filetype=javascript
    elseif l:code =~? 'sql\|query'
        setlocal filetype=sql
    endif
endfunction

if exists('g:started_by_firenvim')
    set guifont=JetBrainsMono\ Nerd\ Font:h12
    augroup FirenvimSize
        autocmd!
        autocmd UIEnter * call timer_start(50, {-> execute('if &lines < 10 | set lines=10 | endif')})
    augroup END

    " Increase/decrease height by 5 lines
    nnoremap <silent> <S-Up> :let &lines += 5<CR>
    nnoremap <silent> <S-Down> :let &lines -= 5<CR>

    " Increase/decrease width by 10 columns
    nnoremap <silent> <S-Right> :let &columns += 10<CR>
    nnoremap <silent> <S-Left> :let &columns -= 10<CR>

    augroup FirenvimLeetcode
        autocmd!
        autocmd BufEnter *leetcode* call s:DetectLeetcodeFiletype()
    augroup END

    augroup FirenvimFolds
        autocmd!
        autocmd BufEnter * setlocal nofoldenable
    augroup END
endif

" neovide
if exists("g:neovide")
    set guifont=CaskaydiaCove\ Nerd\ Font:h12
    let g:neovide_floating_blur_amount_x = 2.0
    let g:neovide_floating_blur_amount_y = 2.0
    let g:neovide_floating_shadow = v:true
    let g:neovide_floating_z_height = 10
    let g:neovide_light_angle_degrees = 45
    let g:neovide_light_radius = 5

    let g:neovide_confirm_quit = v:true
    let g:neovide_cursor_animate_command_line = v:false
    set title
      set titlestring=%{expand('%:t')\ !=\ ''\ ?\ expand('%:p:h:t')\ .\ '/'\ .\ expand('%:t')\ .\ (&modified\ ?\ '\ [+]'\ :\ '')\ .\ '\ -\ Neovide'\ :\ 'Neovide'}

    set guicursor=n-v-c-sm:block-Cursor,i-ci-ve:ver25-Cursor,r-cr-o:hor20-Cursor

    augroup NeovideCursorColor
    autocmd!
    autocmd ColorScheme,VimEnter * highlight Cursor guifg=#222436 guibg=#528BFF | let &guicursor = &guicursor
    augroup END
endif
