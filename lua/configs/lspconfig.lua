local configs = require "nvchad.configs.lspconfig"

local servers = {
    clangd = {},
    bashls = {},
    yamlls = {},
    cmake = {},
    biome = {},
    pylsp = {},
    lua_ls = {},
}

for name, opts in pairs(servers) do
    opts.on_init = configs.on_init
    opts.on_attach = configs.on_attach
    opts.capabilities = configs.capabilities

    require("lspconfig")[name].setup(opts)
end

