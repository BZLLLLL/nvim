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
        dashboard = {
            enabled = true,
            sections = {
                { section = "header", padding = 1, indent = 8 },
                { section = "keys", gap = 1, padding = 1 },
                { section = "startup" },
                {
                    pane = 2,
                    section = "terminal",
                    enabled = function()
                        return Snacks.git.get_root() == nil
                    end,
                    cmd = "pwd | cowsay",
                    hl = "header",
                    padding = 1,
                    indent = 8,
                    ttl = 5 * 60,
                },
                { pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
                { pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
                {
                    pane = 2,
                    icon = " ",
                    title = "Git Status",
                    section = "terminal",
                    enabled = function()
                        return Snacks.git.get_root() ~= nil
                    end,
                    cmd = "git status --short --branch --renames",
                    height = 5,
                    padding = 1,
                    ttl = 5 * 60,
                    indent = 3,
                },
                {
                    pane = 2,
                    icon = " ",
                    title = "Git Diff",
                    section = "terminal",
                    enabled = function()
                        return Snacks.git.get_root() ~= nil
                    end,
                    cmd = "git --no-pager diff --stat -B -M -C",
                    height = 5,
                    padding = 1,
                    ttl = 5 * 60,
                    indent = 3,
                },
            },
        },
        indent = { enabled = true },
        input = { enabled = true },
        notifier = { enabled = true },
        quickfile = { enabled = true },
        scroll = { enabled = true },
        statuscolumn = {
            left = { "mark" }, -- priority of signs on the left (high to low)
            right = { "fold", "git" }, -- priority of signs on the right (high to low)
            enabled = true,
        },
        words = { enabled = true },
        lazygit = {
            configure = true,
        },
    },
    keys = {
        { "<leader>lg", function() Snacks.lazygit() end, desc = "Snakes LazyGit" },
        { "<leader>snh", function() Snacks.notifier.show_history() end, desc = "Snacks Notifier History"},
        { "<leader>co", function() Snacks.bufdelete.other() end, desc = "Snacks Close Other Buffers"},
        { "<leader>gf", function() Snacks.lazygit.log_file() end, desc = "Snacks Lazygit Current File History" },
        { "<leader>cr", function() Snacks.rename.rename_file() end, desc = "Snacks Rename File" },
        { "]]",         function() Snacks.words.jump(vim.v.count1) end, desc = "Snacks Next Reference", mode = { "n", "t" } },
        { "[[",         function() Snacks.words.jump(-vim.v.count1) end, desc = "Snacks Prev Reference", mode = { "n", "t" } },
        {
            "<leader>N",
            desc = "Neovim News",
            function()
                Snacks.win({
                    file = vim.api.nvim_get_runtime_file("doc/news.txt", false)[1],
                    width = 0.6,
                    height = 0.6,
                    wo = {
                        spell = false,
                        wrap = false,
                        signcolumn = "yes",
                        statuscolumn = " ",
                        conceallevel = 3,
                    },
                })
            end,
        }
    }

}

return { M }
