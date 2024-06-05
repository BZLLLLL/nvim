return {
    {
        'nvim-telescope/telescope.nvim',
        lazy = false,
        dependencies = {
            "ahmedkhalf/project.nvim",
        },
        keys = {
            { "<leader>fp", mode = { "n", "x", "o" }, function() require'telescope'.extensions.projects.projects{} end, desc = "projects" },
        },
    }
}
