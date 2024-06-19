local M = {
    'smoka7/hop.nvim',
    lazy = false,
    version = "*",
    opts = {
        keys = 'etovxqpdygfblzhckisuran'
    },
    keys = {
        { "<A-s>", mode = { "n", "x", "o", "v" }, "<cmd>HopAnywhereMW<CR>", desc = "HopAnywhere" },
        { "S", mode = { "n", "x", "o", "v" }, "<cmd>HopChar1<CR>", desc = "HopChar1" },
        { "<A-l>", mode = { "n", "x", "o", "v" }, "<cmd>HopLineMW<CR>", desc = "HopLine" },
        { "<A-w>", mode = { "n", "x", "o", "v" }, "<cmd>HopWordMW<CR>", desc = "HopWord" },
        { "<A-b>", mode = { "n", "x", "o", "v" }, "<cmd>HopVertical<CR>", desc = "HopVertical" },
    },
}

return { M }
