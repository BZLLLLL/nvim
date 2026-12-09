-- https://github.com/NeogitOrg/neogit
local M = {
    "NeogitOrg/neogit",
    lazy = false,
    dependencies = {
        "nvim-lua/plenary.nvim",         -- required
        "sindrets/diffview.nvim",        -- optional - Diff integration

        -- Only one of these is needed.
        -- "nvim-telescope/telescope.nvim", -- optional
        -- "ibhagwan/fzf-lua",              -- optional
        "echasnovski/mini.pick",         -- optional
    },
    config = true,
    keys = {
        { "<leader>gn", "<cmd>Neogit kind=floating<cr>", desc = "NeoGit" }
    }
}

return {  }
