vim.g.mapleader = " "

-- == Insert ==
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode", silent = true })

-- == Visual ==
vim.keymap.set("v", "H", "^",   { desc = "Move to line start (non-blank)", silent = true })
vim.keymap.set("v", "L", "$",   { desc = "Move to line end", silent = true })
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and keep selection", silent = true })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and keep selection", silent = true })
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selected lines down and reformat", silent = true })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selected lines up and reformat", silent = true })

-- == Normal ==
vim.keymap.set("n", "H", "^", { desc = "Move to line start (non-blank)", silent = true })
vim.keymap.set("n", "L", "$", { desc = "Move to line end", silent = true })
vim.keymap.set("n", "<leader>w", ":wq<CR>", { desc = "Write file", silent = true })
vim.keymap.set("n", "<leader>q", ":q<CR>",  { desc = "Quit file", silent = true })
vim.keymap.set("n", ".", ":bnext<CR>",      { desc = "Switch to next buffer", silent = true })
vim.keymap.set("n", ",", ":bprevious<CR>",  { desc = "Switch to previous buffer", silent = true })
vim.keymap.set("n", "<C-d>", "<C-d>zz",    { desc = "Move down in buffer with cursor centered", silent = true })
vim.keymap.set("n", "<C-u>", "<C-u>zz",    { desc = "Move up in buffer with cursor centered", silent = true })
vim.keymap.set("n", "n",     "nzzzv",      { desc = "Next search result cursor centered", silent = true })
vim.keymap.set("n", "N",     "Nzzzv",      { desc = "Previous search result cursor centered", silent = true })
vim.keymap.set("n", "J",     "mzJ`z",      { desc = "Join lines without moving cursor", silent = true })
vim.keymap.set("n", "<leader>ss", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word cursor is on globally", silent = true })

vim.keymap.set("n", "<leader>sl", ":set splitright<CR>:vsplit<CR>", { desc = "Split window at right", silent = true })
vim.keymap.set("n", "<leader>sh", ":set nosplitright<CR>:vsplit<CR>", { desc = "Split window at left", silent = true })
vim.keymap.set("n", "<leader>sk", ":set nosplitbelow<CR>:split<CR>", { desc = "Split window at up", silent = true })
vim.keymap.set("n", "<leader>sj", ":set splitbelow<CR>:split<CR>", { desc = "Split window bottom", silent = true })

vim.keymap.set("n", "<C-H>", "<C-W><C-H>", {desc = "Go to window left"})
vim.keymap.set("n", "<C-J>", "<C-W><C-J>", {desc = "Go to window down"})
vim.keymap.set("n", "<C-K>", "<C-W><C-K>", {desc = "Go to window up"})
vim.keymap.set("n", "<C-L>", "<C-W><C-L>", {desc = "Go to window right"})

-- == Terminal ==
vim.keymap.set("n", "<leader>tt", ":belowright 15new | term<CR>i", { desc = "Open horizontal terminal and enter insert mode", silent = true })
vim.keymap.set("t", "<ESC>", [[<C-\><C-n>:q<CR>]], { desc = "Close terminal split", silent = true })
