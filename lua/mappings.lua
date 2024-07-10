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

-- Quit
map("n", "q", "<cmd>q<cr>", { desc = "Quit" })
map("n", "Q", "<cmd>qa!<cr>", { desc = "Quit(Force)" })

-- copy in ssh
map('n', '<leader>c', require('osc52').copy_operator, {expr = true})
map('n', '<leader>cc', '<leader>c_', {remap = true})
map('v', '<leader>c', require('osc52').copy_visual)

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
-- map("n", "<leader>e", "<cmd>Neotree<cr>", { desc = "Neotree "})

-- Terminal
map({ "n", "x", "o", "t" }, "<A-i>", "<cmd>Lspsaga term_toggle<cr>", { desc = "lspsaga Float Terminal" })
