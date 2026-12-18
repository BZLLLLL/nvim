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
                { pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
                { pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
                { pane = 2, icon = " ", title = "Git Status", section = "terminal",
                    enabled = function() return Snacks.git.get_root() ~= nil end,
                    cmd = "git status --short --branch --renames", height = 5, padding = 1, ttl = 5 * 60, indent = 3,
                },
                { pane = 2, icon = " ", title = "Git Diff", section = "terminal",
                    enabled = function() return Snacks.git.get_root() ~= nil end,
                    cmd = "git --no-pager diff --stat -B -M -C", height = 5, padding = 1, ttl = 5 * 60, indent = 3,
                },
            },
        },
        indent = { enabled = false },
        input = { enabled = true },
        notifier = { enabled = true },
        quickfile = { enabled = true },
        scroll = { enabled = true },
        scope = { enabled = true },
        statuscolumn = {
            left = { "mark" }, -- priority of signs on the left (high to low)
            right = { "fold", "git" }, -- priority of signs on the right (high to low)
            enabled = true,
        },
        words = { enabled = true },
        lazygit = {
            configure = true,
            config = {
                os = {
                    edit = 'if set -q NVIM; and test -n "$NVIM"; nvim --server "$NVIM" --remote-send "q"; and nvim --server "$NVIM" --remote {{filename}}; else; nvim -- {{filename}}; end',
                    editAtLine = 'if set -q NVIM; and test -n "$NVIM"; nvim --server "$NVIM" --remote-send "q"; and nvim --server "$NVIM" --remote {{filename}}; and nvim --server "$NVIM" --remote-send ":{{line}}<CR>"; else; nvim +{{line}} -- {{filename}}; end',
                    editInTerminal = false,
                },
                gui = {
                    -- set to an empty string "" to disable icons
                    nerdFontsVersion = "3",
                },
            },
        },
        picker = {},
        explorer = {},
    },
    keys = {
        -- buffer
        -- { "<leader>bd", function() Snacks.bufdelete.delete() end, desc = "Snacks delete buffer" },
        -- picker
        -- { "<leader>,", function() Snacks.picker.buffers() end, desc = "Snacks Buffers" },
        -- { "<leader>\\", function() Snacks.picker.grep() end, desc = "Snacks Grep" },
        { "<leader>:", function() Snacks.picker.command_history() end, desc = "Snacks Command History" },
        -- { "<leader><space>", function() Snacks.picker.files() end, desc = "Snacks Find Files" },
        { "<A-e>", function () Snacks.picker.explorer() end, desc = "Snacks Explorer" },
        -- find
        -- { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Snacks Buffers" },
        { "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Snacks Find Config File" },
        -- { "<leader>ff", function() Snacks.picker.files() end, desc = "Snacks Find Files" },
        { "<leader>fg", function() Snacks.picker.git_files() end, desc = "Snacks Find Git Files" },
        { "<leader>fr", function() Snacks.picker.recent() end, desc = "Snacks Recent" },
        -- git
        { "<leader>gc", function() Snacks.picker.git_log() end, desc = "Snacks Git Log" },
        { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Snacks Git Status" },
        -- search
        { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Snacks Keymaps" },
        { "<leader>fp", function() Snacks.picker.projects() end, desc = "Snacks Projects" },
        -- Grep
        { "<leader>sb", function() Snacks.picker.lines() end, desc = "Snacks Buffer Lines" },
        { "<leader>sB", function() Snacks.picker.grep_buffers() end, desc = "Snacks Grep Open Buffers" },
        { "<leader>sg", function() Snacks.picker.grep() end, desc = "Snacks Grep" },
        { "<leader>sm", function() Snacks.picker.smart() end, desc = "Snacks smart" },
        { "<leader>sw", function() Snacks.picker.grep_word() end, desc = "Snacks Visual selection or word", mode = { "n", "x" } },
        -- LSP
        { "gd", function() Snacks.picker.lsp_definitions() end, desc = "Goto Definition" },
        { "gr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "References" },
        { "gI", function() Snacks.picker.lsp_implementations() end, desc = "Goto Implementation" },
        { "gy", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto Type Definition" },
        { "<leader>ss", function() Snacks.picker.lsp_symbols() end, desc = "LSP Symbols" },
        -- other
        { "<leader>lg", function() Snacks.lazygit() end, desc = "Snacks LazyGit" },
        { "<leader>snh", function() Snacks.notifier.show_history() end, desc = "Snacks Notifier History"},
        { "<leader>co", function() Snacks.bufdelete.other() end, desc = "Snacks Close Other Buffers"},
        { "<leader>gf", function() Snacks.lazygit.log_file() end, desc = "Snacks Lazygit Current File History" },
        { "<leader>gB", function() Snacks.gitbrowse() end, desc = "Git Browse", mode = { "n", "v" } },
        { "<leader>gl", function() Snacks.lazygit.log() end, desc = "Lazygit Log (cwd)" },
        { "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss All Notifications" },
        { "<leader>cr", function() Snacks.rename.rename_file() end, desc = "Snacks Rename File" },
        { "]]",         function() Snacks.words.jump(vim.v.count1) end, desc = "Snacks Next Reference", mode = { "n", "t" } },
        { "[[",         function() Snacks.words.jump(-vim.v.count1) end, desc = "Snacks Prev Reference", mode = { "n", "t" } },
    },
    init = function()
        vim.api.nvim_create_autocmd("User", {
            pattern = "VeryLazy",
            callback = function()
                -- Setup some globals for debugging (lazy-loaded)
                _G.dd = function(...) Snacks.debug.inspect(...) end
                _G.bt = function() Snacks.debug.backtrace() end
                vim.print = _G.dd -- Override print to use snacks for `:=` command
                -- Create some toggle mappings
                Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
                Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
                Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
                Snacks.toggle.diagnostics():map("<leader>ud")
                Snacks.toggle.line_number():map("<leader>ul")
                Snacks.toggle.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 }):map("<leader>uc")
                Snacks.toggle.treesitter():map("<leader>uT")
                Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
                Snacks.toggle.inlay_hints():map("<leader>uh")
                Snacks.toggle.dim():map("<leader>uD")
            end,
        })
    end,
}

return { M }
