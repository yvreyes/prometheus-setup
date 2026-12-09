return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",

        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },

        cmd = "Neotree",

        keys = {
            {
                "<leader>e",
                "<cmd>Neotree toggle filesystem left<CR>",
                desc = "Toggle file explorer",
            },
        },

        opts = {
            close_if_last_window = true,

            window = {
                position = "left",
                width = 30,
            },

            filesystem = {
                filtered_items = {
                    visible = false,
                    hide_dotfiles = false,
                    hide_gitignored = false,
                },

                follow_current_file = {
                    enabled = true,
                },

                use_libuv_file_watcher = true,
            },
        },
    },
}
