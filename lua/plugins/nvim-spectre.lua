-- https://github.com/nvim-pack/nvim-spectre
local M = {
    "nvim-pack/nvim-spectre",
    event = "BufRead",
    config = function()
        require("spectre").setup({
            mapping={
                ['close'] = {
                    map = "q",
                    cmd = "<cmd>lua require('spectre').toggle()<cr>",
                    desc = "Toggle Spectre"
                },
            },
        })
    end,
    keys = {
        { '<leader>st', function() require("spectre").toggle() end, desc = "Toggle Spectre" },
        { '<leader>sw', function() require("spectre").open_visual({select_word=true}) end, desc = "Search current word" },
        { '<leader>sw', '<esc><cmd>lua require("spectre").open_visual()<CR>', mode = "v", desc = "Search current word" },
        { '<leader>sp', function() require("spectre").open_file_search({select_word=true}) end, desc = "Search on current file" },
        { '<leader>sp', '<esc><cmd>lua require("spectre").open_file_search()<CR>', mode = "v", desc = "Search current word" },
    }
}

return { M }
