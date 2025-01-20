-- nvchad

-- local configs = require "nvchad.configs.lspconfig"

-- local servers = {
--     clangd = {},
--     bashls = {},
--     yamlls = {},
--     cmake = {},
--     biome = {},
--     pylsp = {},
--     lua_ls = {},
--     rust_analyzer = {},
-- }

-- for name, opts in pairs(servers) do
--     opts.on_init = configs.on_init
--     opts.on_attach = configs.on_attach
--     opts.capabilities = configs.capabilities

--     require("lspconfig")[name].setup(opts)
-- end

-- nvchad starter
require("nvchad.configs.lspconfig").defaults()

local lspconfig = require "lspconfig"

-- EXAMPLE
local servers = { "clangd", "bashls", "yamlls", "cmake", "pylsp", "rust_analyzer" }
local nvlsp = require "nvchad.configs.lspconfig"

-- lsps with default config
for _, lsp in ipairs(servers) do
  lspconfig[lsp].setup {
    on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  }
end

-- configuring single server, example: typescript
-- lspconfig.ts_ls.setup {
--   on_attach = nvlsp.on_attach,
--   on_init = nvlsp.on_init,
--   capabilities = nvlsp.capabilities,
-- }
