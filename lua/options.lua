require "nvchad.options"

-- add yours here!

-- Change Which-key timeout to 100
vim.o.timeout = true
vim.o.timeoutlen = 100
-- 当文件被外部程序修改时，自动加载
vim.o.autoread = true
vim.bo.autoread = true
-- jk移动时光标下上方保留8行
vim.o.scrolloff = 8
vim.o.sidescrolloff = 8
-- 禁止创建备份文件
vim.o.backup = false
vim.o.writebackup = false
vim.o.swapfile = false
-- cursorline
vim.o.cursorlineopt = "both"

-- 基础缩进设置
vim.opt.expandtab = true      -- 将 Tab 转换为空格
vim.opt.tabstop = 4           -- Tab 显示为 4 个空格
vim.opt.shiftwidth = 4        -- 自动缩进 4 个空格
vim.opt.softtabstop = 4       -- 编辑时 Tab 键插入 4 个空格

-- 可选：智能缩进
vim.opt.smartindent = true    -- 智能缩进
vim.opt.autoindent = true     -- 自动缩进

-- 开启 list 模式（显示不可见字符）
vim.opt.list = true
-- 自定义 listchars：trail 表示行尾空格，显示为 "·"
vim.opt.listchars = {
    tab = "» ",   -- Tab 显示为 "» " (可选)
    trail = "·",  -- 行尾空格显示为 "·" (核心)
    nbsp = "␣",   -- 不间断空格显示为 "␣" (可选)
}

vim.api.nvim_set_hl(0, "Visual", { bg = "#3b4252", fg = "NONE" })

