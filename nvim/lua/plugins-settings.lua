-- lualine --
require('lualine').setup {
  options = {
    icons_enabled = true,
    -- theme = 'onedark',
    theme = 'palenight',
    -- component_separators = '|',
    component_separators = {},
    -- section_separators = { left = '', right = '' },
    section_separators = {},
  },
  sections = {
    lualine_a = {'mode'},
    lualine_b = {'branch'},
    lualine_c = {
            {
            'filename',
            symbols = {
                newfile_status = false,
                unnamed = '',
                newfile = '',
            }
        }
},
    lualine_x = {'progress', 'filetype'},
    lualine_y = {'diagnostics'},
    lualine_z = {}
  },
  extensions = {}
}


-- hide filename in firenvim
if vim.g.started_by_firenvim == true then
    require("lualine").setup({
        sections = {
            lualine_c = {},
            lualine_x = {},
            lualine_y = {},
        },
    })
end

-- neoscroll --

require('neoscroll').setup({--
    mappings = {'<C-u>', '<C-d>', '<C-b>', '<C-f>',
                '<C-y>', '<C-e>', 'zt', 'zz', 'zb'},
    hide_cursor = true,          -- Hide cursor while scrolling
    stop_eof = true,             -- Stop at <EOF> when scrolling downwards
    use_local_scrolloff = false, -- Use the local scope of scrolloff instead of the global scope
    respect_scrolloff = false,   -- Stop scrolling when the cursor reaches the scrolloff margin of the file
    cursor_scrolls_alone = true, -- The cursor will keep on scrolling even if the window cannot scroll further
    easing_function = nil,        -- Default easing function
    pre_hook = nil,              -- Function to run before the scrolling animation starts
    post_hook = nil,              -- Function to run after the scrolling animation ends
})

-- barbar.nvim --

-- alt+x -> close buffer
vim.g.bufferline = {
    animation = false,
    auto_hide = false,
    tabpages = false,
    clickable = true,
    icons = 'both',
    icon_separator_active = '',
    icon_separator_inactive = '',
    icon_close_tab = '',
    icon_close_tab_modified = '●',

}


-- toggleterm.nvim
require("toggleterm").setup {
    open_mapping = [[<c-\>]],
    direction = 'vertical',
    size = 50,
    border = 'curved',
    insert_mappings = true,
    shade_terminals = true,
    shading_factor = '1',
    close_on_exit = false

}

-- blink.cmp
require('blink.cmp').setup({
  -- keymap = { preset = 'super-tab' },

  appearance = {
    nerd_font_variant = 'mono'
  },

  completion = {
  --   documentation = { auto_show = false }
    list = {
      selection = {
        preselect = false, -- Don't highlight the first item until you press Tab
        auto_insert = false, -- Don't insert text into the file while traversing
      },
    },
  },


  keymap = {
    preset = 'none',
    ['<Tab>'] = { 'select_next', 'fallback' },
    ['<S-Tab>'] = { 'select_prev', 'fallback' },
    ['<Down>'] = { 'select_next', 'fallback' },
    ['<Up>'] = { 'select_prev', 'fallback' },
    ['<CR>'] = { 'accept', 'fallback' },
  },

  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },

  fuzzy = {
    implementation = "prefer_rust_with_warning"
  },
 vim.lsp.enable({
      'clangd',
      'ts_ls',
      'html',
      'cssls',
      'pyright',
      'bashls',
   })
})

require("nvim-autopairs").setup {}

-- indent-blankline.nvim
-- require("indent_blankline").setup {

-- }
require("ibl").setup()
