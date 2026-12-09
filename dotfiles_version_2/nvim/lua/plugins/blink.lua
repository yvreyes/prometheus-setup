return {
    {
        "saghen/blink.cmp",
        version = "1.*",

        dependencies = {
            "L3MON4D3/LuaSnip",
            "rafamadriz/friendly-snippets",
        },

        opts = {
            keymap = {
                preset = "default",

                ["<C-k>"] = {
                    "show_signature",
                    "hide_signature",
                    "fallback",
                },
            },

            completion = {
                documentation = {
                    auto_show = false,
                },
            },

            signature = {
                enabled = true,
            },

            sources = {
                default = {
                    "lsp",
                    "path",
                    "snippets",
                    "buffer",
                },
            },

            snippets = {
                preset = "luasnip",
            },

            fuzzy = {
                implementation = "prefer_rust_with_warning",
            },
        },

        opts_extend = {
            "sources.default",
        },
    },
}
