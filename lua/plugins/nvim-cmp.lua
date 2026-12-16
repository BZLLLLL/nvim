local M = {
    "hrsh7th/nvim-cmp",
    dependencies = {
        {
            "hrsh7th/cmp-cmdline",
            event = "CmdlineEnter",
            config = function()
                local cmp = require "cmp"
                cmp.setup.cmdline({"/", "?"} , {
                    completion = { completeopt = 'menu,menuone,noselect' },
                    mapping = cmp.mapping.preset.cmdline(),
                    sources = { { name = "buffer" } },
                })

                cmp.setup.cmdline(":", {
                    completion = { completeopt = 'menu,menuone,noselect' },
                    mapping = cmp.mapping.preset.cmdline(),
                    sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
                    matching = { disallow_symbol_nonprefix_matching = false },
                })
            end,
        },
    },
    -- opts = {
    --     mapping = {
    --         ["<Tab>"] = cmp.mapping(function(fallback)
    --             if cmp.visible() then
    --                 cmp.select_next_item({behavior = cmp.SelectBehavior.Select})
    --             elseif require("luasnip").expand_or_jumpable() then
    --                 require("luasnip").expand_or_jump()
    --             else
    --                 fallback()
    --             end
    --         end, { "i", "s" }),
    --
    --         ["<S-Tab>"] = cmp.mapping(function(fallback)
    --             if cmp.visible() then
    --                 cmp.select_prev_item({behavior = cmp.SelectBehavior.Select})
    --             elseif require("luasnip").jumpable(-1) then
    --                 require("luasnip").jump(-1)
    --             else
    --                 fallback()
    --             end
    --         end, { "i", "s" }),
    --     },
    -- },
}

return { M }
