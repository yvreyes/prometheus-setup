local map = vim.keymap.set

local opts = { noremap = true, silent = true }

-- Save and quit
map("n", "<leader>w", "<cmd>write<CR>", opts)
map("n", "<leader>q", "<cmd>quit<CR>", opts)
map("n", "<leader>x", "<cmd>x<CR>", opts)

-- Clear search highlights
map("n", "<Esc>", "<cmd>nohlsearch<CR>", opts)

-- Window navigation
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- Move selected lines
map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)

-- Telescope: Fuzzy Finder
local builtin = "<cmd>Telescope "

map("n", "<leader>ff", builtin .. "find_files<CR>", {
    desc = "Find files",
})

map("n", "<leader>fg", builtin .. "live_grep<CR>", {
    desc = "Search project text",
})

map("n", "<leader>fb", builtin .. "buffers<CR>", {
    desc = "Find open buffers",
})

map("n", "<leader>fr", builtin .. "oldfiles<CR>", {
    desc = "Find recent files",
})

map("n", "<leader>fm", function()
    require("conform").format({
        async = true,
        lsp_format = "fallback",
    })
end, {
    desc = "Format file",
})

-- ==========================================
-- LSP: Code Navigation and Actions
-- ==========================================

local lsp = vim.lsp.buf

-- Documentation
map("n", "K", lsp.hover, {
    desc = "Show documentation",
})

-- Code navigation
map("n", "gd", lsp.definition, {
    desc = "Go to definition",
})

map("n", "gD", lsp.declaration, {
    desc = "Go to declaration",
})

map("n", "<leader>cr", lsp.references, {
    desc = "Find references",
})

-- Code editing
map("n", "<leader>rn", lsp.rename, {
    desc = "Rename symbol",
})

map("n", "<leader>ca", lsp.code_action, {
    desc = "Code actions",
})

-- Diagnostics
map("n", "[d", vim.diagnostic.goto_prev, {
    desc = "Previous diagnostic",
})

map("n", "]d", vim.diagnostic.goto_next, {
    desc = "Next diagnostic",
})
