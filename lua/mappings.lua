require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Move in different window using the <ctrl> hjkl keys
map("n", "<A-Left>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<A-Down>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<A-Up>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("n", "<A-Right>", "<C-w>l", { desc = "Go to Right Window", remap = true })

-- Save
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- Open Exporer
map("n", "<A-e>", "<cmd>NvimTreeToggle<cr>", { desc = "Open File Explorer" })

-- Quit
map("n", "q", "<cmd>q<cr>", { desc = "Quit" })
map("n", "Q", "<cmd>qa!<cr>", { desc = "Quit(Force)" })

-- close other buffers
map("n", "<leader>co", function () require("nvchad.tabufline").closeAllBufs() end, { desc = "Close Other Buffers"})

-- copy in with OSC52
map('v', '<C-c>', '"+y')
map('n', '<C-c>', '"+yy')

-- 按 d 键只删除选中的文本而不将其放入剪贴板
map({'n', 'v'}, 'd', '"_d')

-- 在插入模式下，使用 Ctrl+c 退出插入模式并复制当前行到系统剪贴板
map('i', '<C-c>', '<Esc>"+yya')

-- Lazy
map("n", "<leader>la", "<cmd>Lazy<cr>", { desc = "Lazy plugins" })

-- Terminal
-- map({ "n", "x", "o", "t" }, "<A-i>", "<cmd>Lspsaga term_toggle<cr>", { desc = "lspsaga Float Terminal" })

-- cwd
map("n", "<leader>cd", "<cmd>cd %:p:h<cr>:pwd<cr>", { desc = "Change Directory" })

-- map({ "n", "t" }, "<A-i>",
--     function()
--         require("nvchad.term").toggle {
--             pos = "float",
--             id = "floatTerm",
--             float_opts = {
--                 width = 0.7,
--                 height = 0.7,
--             },
--         }
--     end,
--     { desc = "Terminal Toggle Floating term" })

-- spectre
map('n', '<leader>ss', '<cmd>lua require("spectre").toggle()<CR>', {
    desc = "Toggle Spectre"
})
map('n', '<leader>sw', '<cmd>lua require("spectre").open_visual({select_word=true})<CR>', {
    desc = "Search current word"
})
map('v', '<leader>sw', '<esc><cmd>lua require("spectre").open_visual()<CR>', {
    desc = "Search current word"
})
map('n', '<leader>sp', '<cmd>lua require("spectre").open_file_search({select_word=true})<CR>', {
    desc = "Search on current file"
})

-- Move current line down
map("n", "<A-j>", ":m .+1<CR>==")

-- Move current line up
map("n", "<A-k>", ":m .-2<CR>==")

-- Move in different Tab
map({ "i", "x", "n", "s", "t" }, "<S-Up>", "<cmd>tabnew<cr>", { desc = "Create New Tab" })
map({ "i", "x", "n", "s", "t" }, "<S-Left>", "<cmd>tabnext<cr>", { desc = "Go To Previous Tab" })
map({ "i", "x", "n", "s", "t" }, "<S-Right>", "<cmd>tabnext<cr>", { desc = "Go To Next Tab" })
map({ "i", "x", "n", "s", "t" }, "<S-Down>", "<cmd>tabclose<cr>", { desc = "Close Tab" })

-- Keyboard users
map("n", "<C-t>", function()
    require("menu").open("default")
end, {})

-- mouse users + nvimtree users!
map("n", "<RightMouse>", function()
    vim.cmd.exec '"normal! \\<RightMouse>"'

    local options = vim.bo.ft == "NvimTree" and "nvimtree" or "default"
    require("menu").open(options, { mouse = true })
end, {})
