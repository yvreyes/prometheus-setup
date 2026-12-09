return {
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        config = function()
            require("toggleterm").setup({
                size = 15,
                open_mapping = [[<C-\>]],
                direction = "horizontal",
                shade_terminals = true,
                start_in_insert = true,
                persist_size = true,
                persist_mode = true,
            })
        end,
    },
}
