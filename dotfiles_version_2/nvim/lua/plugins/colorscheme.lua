return {
    {
        "cocopon/iceberg.vim",
        priority = 1000,
        lazy = false,
        config = function()
            vim.opt.termguicolors = true
            vim.cmd.colorscheme("iceberg")
        end,
    },
}
