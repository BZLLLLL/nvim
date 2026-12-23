-- https://nvimdev.github.io/lspsaga/breadcrumbs/
local M = {
    'nvimdev/lspsaga.nvim',
    -- event = 'LspAttach',
    event = "BufRead",
    config = function()
        require('lspsaga').setup({
            definition = {
                keys = {
                    edit = 'o',
                    vsplit = 'v',
                }
            },
            outline = {
                layout = 'float'
            },
            finder = {
                max_height = 0.6,
                keys = {
                    vsplit = 'v',
                    split = 's'
                }
            }
        })
    end,
    dependencies = {
        -- 'nvim-treesitter/nvim-treesitter', -- optional
        -- 'nvim-tree/nvim-web-devicons', -- optional
    },
    keys = {
        { "<A-p>", mode = { "n", "x", "o" }, "<cmd>Lspsaga peek_definition<cr>", desc = "lspsaga peek_definition" },
        { "<A-f>", mode = { "n", "x", "o" }, "<cmd>Lspsaga finder<cr>",          desc = "lspsaga lsp_finder" },
        { "<A-o>", mode = { "n", "x", "o" }, "<cmd>Lspsaga outline<cr>",         desc = "lspsaga outline" },
        { "<leader>lh", mode = { "n", "x", "o" }, "<cmd>Lspsaga hover_doc<cr>", desc = "lspsaga hover_doc" },
    }
}

local N = {
    'nvimdev/indentmini.nvim',
    event = 'BufEnter',
    config = function()
        require('indentmini').setup({
            char = '|',
            exclude = {
                'erlang',
                'markdown',
            }
        })
        -- use comment color
        vim.cmd.highlight('default link IndentLine Comment')
    end,
}

return { M, N }

