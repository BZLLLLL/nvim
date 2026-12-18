vim.g.base46_cache = vim.fn.stdpath "data" .. "/nvchad/base46/"
vim.g.mapleader = " "

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- OSC 52 剪贴板：yank 同步到终端，从而进入本机剪贴板。
-- 只有终端声明支持 OSC 52（vim.g.termfeatures.osc52）时才向终端查询粘贴内容，
-- 否则（如 VS Code 集成终端）查询会一直等不到响应，直接退回内部缓存。
local osc52 = require "vim.ui.clipboard.osc52"
-- 缓存格式与 paste 返回值一致：{ lines, regtype }
local clipboard_cache = { ['+'] = {}, ['*'] = {} }
-- 终端自称支持 OSC 52 但实际不回应查询时，只尝试一次，之后不再等待
local osc52_queryable = nil

local function osc52_copy(reg)
    local send = osc52.copy(reg)
    return function(lines, regtype)
        clipboard_cache[reg] = { lines, regtype }
        pcall(send, lines)
    end
end

local function osc52_paste(reg)
    return function()
        local termfeatures = vim.g.termfeatures
        if osc52_queryable ~= false and termfeatures and termfeatures.osc52 then
            local contents
            local id = vim.api.nvim_create_autocmd('TermResponse', {
                callback = function(ev)
                    local encoded = ev.data.sequence:match("\27%]52;%w?;([A-Za-z0-9+=/]*)")
                    if encoded then
                        contents = vim.base64.decode(encoded)
                        return true
                    end
                end,
            })
            vim.api.nvim_ui_send(("\27]52;%s;?\27\\"):format(reg == '+' and 'c' or 'p'))
            vim.wait(100, function() return contents ~= nil end)
            pcall(vim.api.nvim_del_autocmd, id)
            osc52_queryable = contents ~= nil
            if contents then
                clipboard_cache[reg] = { vim.split(contents, '\n', { plain = true }), 'v' }
                return clipboard_cache[reg]
            end
        end
        return clipboard_cache[reg]
    end
end

vim.g.clipboard = {
    name = 'OSC 52',
    copy = {
        ['+'] = osc52_copy('+'),
        ['*'] = osc52_copy('*'),
    },
    paste = {
        ['+'] = osc52_paste('+'),
        ['*'] = osc52_paste('*'),
    },
}

local lazy_config = require "configs.lazy"

-- load plugins
---@diagnostic disable-next-line: different-requires
require("lazy").setup({
    {
        "NvChad/NvChad",
        lazy = false,
        branch = "v2.5",
        import = "nvchad.plugins",
    },
    { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "autocmds"

vim.schedule(function()
    require "mappings"
end)
