local M = {
    "karb94/neoscroll.nvim",
    lazy = false,
    config = function ()
        require('neoscroll').setup({})
    end
}

return { M }
