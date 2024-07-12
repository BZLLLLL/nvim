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
        { "<leader>m", "<cmd>lua MiniFiles.open()<cr>", desc = "Mini Files" }
    }
}

return { M }
