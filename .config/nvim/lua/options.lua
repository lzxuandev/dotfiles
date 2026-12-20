-- == General ==
vim.g.encoding     = "utf-8"
vim.o.fileencoding = "utf-8"
vim.o.clipboard    = "unnamedplus"
vim.o.hidden       = true
vim.o.updatetime   = 300
vim.o.signcolumn   = "yes"
vim.o.mouse        = "nvchar"

-- == Appereance ==
vim.o.number         = false
vim.o.relativenumber = false
vim.o.numberwidth    = 4
vim.o.cmdheight      = 0
vim.o.winbar         = " "
vim.o.laststatus     = 3
vim.o.ruler          = false
vim.o.showcmd        = false
vim.o.showmode       = false
vim.o.guicursor      = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,sm:block,a:blinkwait700-blinkoff400-blinkon250"
vim.o.termguicolors  = true
vim.o.fillchars      = "eob: ,vert:│,horiz:─,fold:·"

vim.o.splitbelow     = true
vim.o.splitright     = true
vim.o.inccommand     = "split"

-- == Scroll ==
vim.o.scrolloff      = 999
vim.o.sidescrolloff  = 999
vim.o.smoothscroll   = true

-- == Indent ==
vim.o.autoindent     = true
vim.o.smartindent    = true
vim.o.expandtab      = true
vim.o.shiftwidth     = 4
vim.o.tabstop        = 4
vim.o.softtabstop    = 4
vim.o.breakindent    = true
vim.o.breakindentopt = "shift:4"
vim.o.wrap           = false

-- == Completion ==
vim.o.complete       = ".,w,b,u,t,i,d"
vim.o.completeopt    = "menu,menuone,noselect,popup,preview"

-- == Search ==
vim.o.hlsearch       = true
vim.o.incsearch      = true
vim.o.ignorecase     = true
vim.o.smartcase      = true
vim.o.showmatch      = false

-- == File ==
vim.o.autochdir      = false
vim.o.autoread       = true
vim.o.autowrite      = true
vim.o.autowriteall   = true
vim.o.binary         = true
vim.o.undofile       = true
vim.o.undodir        = vim.fn.stdpath("data") .. "/undodir"
vim.o.modifiable     = true
vim.o.history        = 100
vim.o.backup         = false
vim.o.swapfile       = false
