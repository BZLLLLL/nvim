local M = {
    'echasnovski/mini.files',
    version = false,
    lazy = false,
    config = function()
        require('mini.files').setup{
            -- config
            mappings = {
                go_in = '<Enter>',
                go_out = '<ESC>',
            }
        }
    end,
    keys = {
        { "<A-m>", "<cmd>lua MiniFiles.open()<cr>", desc = "Mini Files" }
    }
}

local N = { 'echasnovski/mini.icons', version = false }

return { M, N }
