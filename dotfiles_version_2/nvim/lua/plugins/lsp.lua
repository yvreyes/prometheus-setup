return {
    {
        "mason-org/mason.nvim",
        cmd = "Mason",
        opts = {},
    },

    {
        "neovim/nvim-lspconfig",
        lazy = false,
        config = function()
            vim.lsp.enable({
                "pyright",
                "clangd",
                "ts_ls",
                "html",
                "cssls",
                "sqlls",
                "lua_ls",
            })
        end,
    },

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },
        opts = {
            automatic_enable = false,
        },
    },
}
