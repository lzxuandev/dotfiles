vim.pack.add({
    "https://github.com/mofiqul/vscode.nvim",
    "https://github.com/goolord/alpha-nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/mbbill/undotree",
    "https://github.com/nvim-tree/nvim-tree.lua",
    "https://github.com/cappyzawa/trim.nvim",
    "https://github.com/windwp/nvim-autopairs",
    "https://gitlab.com/HiPhish/rainbow-delimiters.nvim",
    "https://github.com/brenoprata10/nvim-highlight-colors",
    "https://github.com/kylechui/nvim-surround",

    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/nvim-treesitter/nvim-treesitter",
    "https://github.com/saghen/blink.cmp",
    "https://github.com/saghen/blink.lib",
    "https://github.com/rafamadriz/friendly-snippets",
})

local files = vim.fn.readdir(vim.fn.stdpath("config") .. "/lua/plugins")
table.sort(files)

for _, file in ipairs(files) do
  if file:match("%.lua$") then
    require("plugins." .. file:gsub("%.lua$", ""))
  end
end
