require "nvchad.autocmds"

-- 关闭最后一个有效 buffer 后退出 Neovim
vim.api.nvim_create_autocmd("BufDelete", {
    nested = true,
    callback = function()
        -- BufDelete 触发时，被删除的 buffer 还在列表中
        -- 等删除完成后再检查
        vim.schedule(function()
            local bufs = vim.fn.getbufinfo({ buflisted = 1 })

            local only_empty = #bufs == 1
                and bufs[1].name == ""
                and bufs[1].changed == 0
                and bufs[1].linecount == 1

            if #bufs == 0 or only_empty then
                vim.cmd("qa!")
            end
        end)
    end,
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

-- Turn off paste mode when leaving insert
vim.api.nvim_create_autocmd("InsertLeave", {
    pattern = "*",
    command = "set nopaste",
})

-- Disable the concealing in some file formats
-- The default conceallevel is 3 in LazyVim
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "json", "jsonc", "markdown" },
    callback = function()
        vim.opt.conceallevel = 0
    end,
})

