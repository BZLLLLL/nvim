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
