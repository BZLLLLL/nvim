-- https://github.com/f-person/git-blame.nvim
local M = {
    'f-person/git-blame.nvim',
    event = "BufRead",
    config = function ()
        require('gitblame').setup {
            --Note how the `gitblame_` prefix is omitted in `setup`
            enabled = true,
        }
    end
}

-- https://github.com/sindrets/diffview.nvim
-- https://github.com/dlyongemallo/diffview-plus.nvim
local N = {
    "dlyongemallo/diffview-plus.nvim",
    lazy = false,
    keys = {
        { '<leader>dv', "<cmd>DiffviewToggle<cr>", desc = "Open yazi at the current file" },
    },
}

return { M, N }

