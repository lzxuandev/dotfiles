require('nvim-treesitter').setup {
    install_dir = vim.fn.stdpath('data') .. '/site',
    highlight = { enable = true },
    indent = { enable = true },

}

vim.wo.foldmethod = 'expr'
vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99

require('nvim-treesitter').install { 'c', 'cpp', 'lua', 'rust', 'javascript', 'html'}

vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'c' , 'cpp', 'lua', 'rs', 'js', 'html'},
    callback = function() vim.treesitter.start() end,

})
