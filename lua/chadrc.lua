-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@class ChadrcConfig
local M = {}

M.base46 = {
    theme = "nightowl",
    transparency = true,
}

-- nvdash（启动页 Dashboard）
-- M.nvdash = {
--     load_on_startup = true,
-- }

M.ui = {
    tabufline = {
        treeOffsetFt = "snacks_picker_list",
        bufwidth = 18,
        order = { "treeOffset", "buffers", "tabs", "btns" },
    },
    cmp = {
        style = "atom_colored", -- default/flat_light/flat_dark/atom/atom_colored
    },
    statusline = {
        theme = "vscode_colored", -- default/vscode/vscode_colored/minimal
    },
}

M.term = {
    float = {
        row = 0.15, col = 0.15,
        width = 0.7, height = 0.7,
    },
}

return M
