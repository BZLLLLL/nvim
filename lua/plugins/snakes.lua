-- https://github.com/folke/snacks.nvim
local M = {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
        -- your configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
        bigfile = { enabled = true },
        dashboard = { enabled = true },
        indent = { enabled = true },
        input = { enabled = true },
        notifier = { enabled = true },
        quickfile = { enabled = true },
        scroll = { enabled = true },
        statuscolumn = { enabled = true },
        words = { enabled = true },
        lazygit = {
            configure = true,
        },
    },
    keys = {
        { "<leader>lg", "<cmd>lua Snacks.lazygit()<cr>", desc = "Snakes LazyGit" },
        { "<leader>snh", "<cmd>lua Snacks.notifier.show_history()<cr>", desc = "Snakes Notifier History"},
        { "<leader>co", "<cmd>lua Snacks.bufdelete.other()<cr>", desc = "Snakes Close Other Buffers"},
    }

}

return { M }
