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
map('v', '<C-c>', require('osc52').copy_visual, { desc = "Copy to clipboard" })

-- Terminal
map({ "n", "x", "o", "t" }, "<A-i>", "<cmd>Lspsaga term_toggle<cr>", { desc = "lspsaga Float Terminal" })

-- Close buffer
map({ "i", "x", "n", "s" }, "<C-x>", "<cmd>WinClosedcr>", { desc = "Close buffer" })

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

