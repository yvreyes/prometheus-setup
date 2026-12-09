return {
    {
        "nvim-telescope/telescope.nvim",
        branch = "master",
        cmd = "Telescope",

        dependencies = {
            "nvim-lua/plenary.nvim",
        },

        config = function()
            require("telescope").setup({
                defaults = {
                    layout_strategy = "horizontal",
                    layout_config = {
                        horizontal = {
                            preview_width = 0.55,
                        },
                    },
                    sorting_strategy = "ascending",
                    prompt_position = "top",
                },
            })
        end,
    },
}
