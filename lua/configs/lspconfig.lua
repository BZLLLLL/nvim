-- nvchad starter
require("nvchad.configs.lspconfig").defaults()

local nvlsp = require "nvchad.configs.lspconfig"

-- EXAMPLE
local servers = { "clangd", "bashls", "yamlls", "cmake", "pylsp", "rust_analyzer" }

-- 为每个服务器设置配置并启用
for _, lsp in ipairs(servers) do
  vim.lsp.config[lsp] = {
    -- on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  }
  vim.lsp.enable(lsp)
end

