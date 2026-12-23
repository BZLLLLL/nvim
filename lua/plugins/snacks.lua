-- https://github.com/folke/snacks.nvim

-- 用 Snacks.animate 让 explorer 侧边栏展开/收起，主窗口随之平移
local function animate_explorer(picker)
    local names = { "input", "list", "preview" }
    local wins = {}
    for _, name in ipairs(names) do
        local w = picker.layout.wins[name]
        if w and w.win and vim.api.nvim_win_is_valid(w.win) then
            wins[#wins + 1] = { name = name, win = w.win }
        end
    end
    -- 同步三处 hide 标记（w.opts / layout.win_opts / picker.opts.win）并应用到窗口
    local function set_hidden(hidden)
        for _, name in ipairs(names) do
            local w = picker.layout.wins and picker.layout.wins[name]
            if w then
                w.opts.hide = hidden
            end
            if picker.layout.win_opts and picker.layout.win_opts[name] then
                picker.layout.win_opts[name].hide = hidden
            end
            if picker.opts.win and picker.opts.win[name] then
                picker.opts.win[name].hide = hidden
            end
            if w and w.win and vim.api.nvim_win_is_valid(w.win) then
                vim.api.nvim_win_set_config(w.win, { hide = hidden })
            end
        end
    end

    if #wins == 0 then
        -- 布局尚未初始化时也要撤销 hide，否则后续显示会一直隐藏
        set_hidden(false)
        return
    end

    local root_win = picker.layout.root and picker.layout.root.win

    -- 目标宽度优先取解析后的布局配置，避免依赖映射里挂的私有字段
    local target
    local layout = picker.resolved_layout and picker.resolved_layout.layout
    local width = layout and layout.width
    if type(width) == "function" then
        local ok, v = pcall(width, picker.layout and picker.layout.root)
        width = ok and v or nil
    end
    if type(width) == "number" and width > 1 then
        target = width
    elseif root_win and vim.api.nvim_win_is_valid(root_win) then
        local cur = vim.api.nvim_win_get_width(root_win)
        if cur > 1 then
            target = cur
        end
    end

    local function restore_width()
        local r = picker.layout and picker.layout.root
        if r and target then
            r.opts.width = target
        end
    end

    -- 动画被禁用时也要把面板显示出来，否则会一直停在 hide = true
    if not Snacks.animate.enabled() then
        set_hidden(false)
        restore_width()
        return
    end

    set_hidden(true)

    local expanded = false
    local function finish_expand(restore)
        if expanded then
            return
        end
        expanded = true
        set_hidden(false)
        if restore ~= false then
            restore_width()
        end
    end

    -- 先把侧边栏宽度从 1 列展开到目标宽度，中间主窗口随之右移；展开完成后再显示文件树
    if root_win and vim.api.nvim_win_is_valid(root_win) and target and target > 1 then
        vim.api.nvim_win_set_width(root_win, 1)
        Snacks.animate(1, target, function(v, ctx)
            if vim.api.nvim_win_is_valid(root_win) then
                vim.api.nvim_win_set_width(root_win, math.floor(v + 0.5))
            end
            if ctx.done then
                finish_expand()
            end
        end, { id = "explorer-width", duration = { total = 100 }, easing = "outCubic", int = true })
    else
        finish_expand()
    end

    -- 关闭时先播放收起动画，再执行真正的关闭
    local orig_close = picker.close
    local closing = false
    picker.close = function(self, ...)
        if closing then
            return
        end
        if self.closed or not Snacks.animate.enabled() then
            return orig_close(self, ...)
        end
        local close_root = self.layout and self.layout.root and self.layout.root.win
        local close_wins = {}
        for _, name in ipairs(names) do
            local w = self.layout.wins[name]
            if w and w.win and vim.api.nvim_win_is_valid(w.win) then
                close_wins[#close_wins + 1] = w.win
            end
        end
        if not close_root or not vim.api.nvim_win_is_valid(close_root) or #close_wins == 0 then
            return orig_close(self, ...)
        end
        closing = true
        local args = { ... }
        -- 展开动画可能还没结束（同 id 会被下面的收起动画抢占），先补一次收尾
        -- 关闭路径不需要恢复 opts.width，窗口马上销毁
        finish_expand(false)
        local pending = 1
        local finished = false
        local function finish()
            if finished then
                return
            end
            finished = true
            closing = false
            orig_close(self, (table.unpack or unpack)(args))
        end
        local function done()
            pending = pending - 1
            if pending == 0 then
                finish()
            end
        end
        -- 兜底：动画回调异常或未触发时也要保证能关掉，避免 closing 卡死
        vim.defer_fn(finish, 500)
        local width = vim.api.nvim_win_get_width(close_root)
        if width > 1 then
            pending = pending + 1
            Snacks.animate(width, 1, function(v, ctx)
                if vim.api.nvim_win_is_valid(close_root) then
                    vim.api.nvim_win_set_width(close_root, math.floor(v + 0.5))
                end
                if ctx.done then
                    done()
                end
            end, { id = "explorer-width", duration = { total = 100 }, easing = "outCubic", int = true })
        end
        Snacks.animate(0, 100, function(v, ctx)
            local blend = math.floor(v + 0.5)
            for _, win in ipairs(close_wins) do
                if vim.api.nvim_win_is_valid(win) then
                    vim.wo[win].winblend = blend
                end
            end
            if ctx.done then
                done()
            end
        end, { id = "explorer-fade", duration = { total = 100 }, easing = "linear", int = true })
    end
end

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
        { "<A-e>", function ()
            local picker = Snacks.picker.explorer({
                on_show = animate_explorer,
                win = {
                    input = { hide = true },
                    list = { hide = true },
                    preview = { hide = true },
                },
            })
            -- 创建分屏前先把宽度设为 1，避免首帧闪出完整宽度的空侧栏
            -- 若 on_show 已同步执行（picker.shown 为 true），动画已自行处理宽度，不再覆盖
            if picker and not picker.shown and picker.layout and picker.layout.root and Snacks.animate.enabled() then
                local width = picker.layout.root.opts.width
                if type(width) == "number" and width > 1 then
                    picker.layout.root.opts.width = 1
                end
            end
        end, desc = "Snacks Explorer" },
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
