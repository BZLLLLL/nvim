-- https://github.com/luukvbaal/nnn.nvim
local M = {
    "luukvbaal/nnn.nvim",
    config = function()
        require("nnn").setup()
    end,
    keys = {
            -- tnoremap <C-A-n> <cmd>NnnExplorer<CR>
            -- nnoremap <C-A-n> <cmd>NnnExplorer %:p:h<CR>
            -- tnoremap <C-A-p> <cmd>NnnPicker<CR>
            -- nnoremap <C-A-p> <cmd>NnnPicker<CR>
        { "<C-A-n>", "<cmd>NnnExplorer<cr>", desc = "Nnn" },
        { "<C-A-p>", "<cmd>NnnPicker<cr>", desc = "NnnPicker" },
    },
}

return { }
