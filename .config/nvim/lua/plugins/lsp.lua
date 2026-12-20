vim.keymap.set("n", "<leader>ld", "<cmd>split | lua vim.lsp.buf.definition()<CR>", { desc = "LSP: Go to definition in horizontal split" })
vim.keymap.set("n", "<leader>lr", vim.lsp.buf.references,                        { desc = "LSP: Show references" })
vim.keymap.set("n", "<leader>fo", vim.lsp.buf.format,                            { desc = "LSP: Format code" })
vim.keymap.set("n", "K",           vim.lsp.buf.hover,                            { desc = "LSP: Hover documentation" })
vim.keymap.set("n", "D",           "<cmd>lua vim.diagnostic.open_float()<CR>",   { desc = "LSP: Open diagnostic float" })

vim.lsp.config('clangd', {
    cmd = {
        "clangd",
        "--completion-style=detailed",
        "--function-arg-placeholders=0",
    },
	filetypes = { "c", "cpp" }
})

vim.lsp.config('lua_ls', {
    cmd = { 'lua-language-server' },
    settings = { Lua = { diagnostics = { globals = { 'vim' } } } },

})

vim.lsp.enable({ "clangd", "lua_ls"})

vim.diagnostic.config({
	virtual_text = false,
	signs = true,
	underline = true,
	update_in_insert = false,
})
