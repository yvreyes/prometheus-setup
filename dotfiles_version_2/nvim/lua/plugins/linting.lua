return {
    {
        "mfussenegger/nvim-lint",
        event = { "BufReadPost", "BufNewFile" },
        config = function()
            local lint = require("lint")

            lint.linters_by_ft = {
                python = { "ruff" },
                javascript = { "eslint_d" },
                typescript = { "eslint_d" },
                javascriptreact = { "eslint_d" },
                typescriptreact = { "eslint_d" },
                html = { "htmlhint" },
                css = { "stylelint" },
                c = { "cppcheck" },
                cpp = { "cppcheck" },
            }

            vim.api.nvim_create_autocmd({
                "BufWritePost",
                "InsertLeave",
            }, {
                callback = function()
                    lint.try_lint()
                end,
            })
        end,
    },
}
