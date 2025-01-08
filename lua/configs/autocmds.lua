-- 关闭最后一个 buffer 时退出 Neovim
vim.api.nvim_create_autocmd("BufDelete", {
    nested = true,
    callback = function()
        local bufs = vim.fn.getbufinfo({ buflisted = 1 })
        -- vim.print(bufs)

        -- 如果没有其他缓冲区，退出 Neovim
        for _, buf in ipairs(bufs) do
            if buf.name == "" then
                vim.cmd("qa!")
            end
        end
    end
})

-- 重新打开文件时，光标定位到上次关闭时的位置
vim.api.nvim_create_autocmd("BufReadPost", {
    pattern = "*",
    callback = function()
        local line = vim.fn.line "'\""
        if
            line > 1
            and line <= vim.fn.line "$"
            and vim.bo.filetype ~= "commit"
            and vim.fn.index({ "xxd", "gitrebase" }, vim.bo.filetype) == -1
        then
            vim.cmd 'normal! g`"'
        end
    end,
})
