return {
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            preset = "modern",
            delay = 100,
            spec = {
                { "<leader>f", group = "Find / Format" },
                { "<leader>g", group = "Git" },
                { "<leader>c", group = "Code" },
                { "<leader>r", group = "Refactor" },
            },
        },
    },
}
