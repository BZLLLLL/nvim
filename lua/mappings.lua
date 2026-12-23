require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set
local del = vim.keymap.del

map("n", ";", ":", { desc = "CMD enter command mode" })

-- 删除 nvchad 中 terminal 的快捷键
del("n", "<leader>h")
del("n", "<leader>v")
del({ "n", "t" }, "<A-v>")
del({ "n", "t" }, "<A-h>")

-- 删除 nvchad 中 nvimtree 的快捷键
del({ "n" }, "<C-n>")
del({ "n" }, "<leader>e")

-- 重映射 nvchad 中 telescope 的快捷键到 Snacks.picker
del({ "n" }, "<leader>ff")
del({ "n" }, "<leader>fb")
del({ "n" }, "<leader>fo")
del({ "n" }, "<leader>fh")
del({ "n" }, "<leader>fw")
del({ "n" }, "<leader>fa")
del({ "n" }, "<leader>fz")
del({ "n" }, "<leader>ma")
del({ "n" }, "<leader>gt")
del({ "n" }, "<leader>pt")
del({ "n" }, "<leader>cm")
map("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "Snacks Find Files" })
map("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "Snacks Buffers" })
map("n", "<leader>fh", function() Snacks.picker.help() end, { desc = "Snacks Help" })
map("n", "<leader>fd", function() Snacks.picker.git_diff() end, { desc = "Snacks Git Diff" })
map("n", "<leader>ma", function() Snacks.picker.marks() end, { desc = "Snacks Marks" })

-- Move in different window using the <ctrl> hjkl keys
-- map("n", "<A-Left>", "<C-w>h", { desc = "Go to Left Window", remap = true })
-- map("n", "<A-Down>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
-- map("n", "<A-Up>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
-- map("n", "<A-Right>", "<C-w>l", { desc = "Go to Right Window", remap = true })

-- Save
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- Open Exporer
-- map("n", "<A-e>", "<cmd>NvimTreeToggle<cr>", { desc = "Open File Explorer" })

-- Quit
map("n", "q", function() require("nvchad.tabufline").close_buffer() end, { desc = "buffer close" })
-- Close Window
map("n", "<leader>q", "<cmd>close<cr>", { desc = "Close Window" })
-- map("n", "q", "<cmd>q<cr>", { desc = "Quit" })
map("n", "Q", "<cmd>qa!<cr>", { desc = "Quit(Force)" })

-- copy in with OSC52
map('v', '<C-c>', 'y')
map('n', '<C-c>', 'yy')

-- 按 d 键只删除选中的文本而不将其放入剪贴板
map({ 'n', 'v' }, 'd', '"_d')

-- 在插入模式下，使用 Ctrl+c 退出插入模式并复制当前行到系统剪贴板
map('i', '<C-c>', '<Esc>yya')

-- Lazy
map("n", "<leader>la", "<cmd>Lazy<cr>", { desc = "Lazy plugins" })

-- cwd
map("n", "<leader>cd", "<cmd>cd %:p:h<cr>:pwd<cr>", { desc = "Change Directory" })

-- Move current line down
-- map("n", "<A-j>", ":m .+1<CR>==")

-- Move current line up
-- map("n", "<A-k>", ":m .-2<CR>==")

-- Move in different Tab
-- map({ "i", "x", "n", "s", "t" }, "<S-Up>", "<cmd>tabnew<cr>", { desc = "Create New Tab" })
-- map({ "i", "x", "n", "s", "t" }, "<S-Left>", "<cmd>tabprevious<cr>", { desc = "Go To Previous Tab" })
-- map({ "i", "x", "n", "s", "t" }, "<S-Right>", "<cmd>tabnext<cr>", { desc = "Go To Next Tab" })
-- map({ "i", "x", "n", "s", "t" }, "<S-Down>", "<cmd>tabclose<cr>", { desc = "Close Tab" })

-- Keyboard users
map("n", "<C-t>", function() require("menu").open("default") end, {})

-- mouse users + nvimtree users!
map("n", "<RightMouse>", function()
    vim.cmd.exec '"normal! \\<RightMouse>"'

    local options = vim.bo.ft == "NvimTree" and "nvimtree" or "default"
    require("menu").open(options, { mouse = true })
end, {})

-- 以下配置因有其他实现而废弃但不代表下列配置不可使用，因此注释并保留在这,
-- 如需使用下列配置，请仔细检查快捷键设置：

-- Terminal
-- map({ "n", "x", "o", "t" }, "<A-i>", "<cmd>Lspsaga term_toggle<cr>", { desc = "lspsaga Float Terminal" })

-- Close All Buffers
-- map("n", "<leader>ca", function () require("nvchad.tabufline").closeAllBufs() end, { desc = "Nvchad Close All Buffers"})
