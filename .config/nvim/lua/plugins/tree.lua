vim.keymap.set('n', '<leader>e', ':NvimTreeToggle<CR>', { silent = true, desc = 'Toggle NvimTree' })

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("nvim-tree").setup({

    hijack_cursor = true,

    sort = {
        -- sorter = "extension",
    },

    view = {
        width = 30,
        side = "left",
        cursorline = true,
    },

    renderer = {
        group_empty = true,
        root_folder_label = ":t",
        icons = {
            show = {
                git = false
            }
        }
    },

    filters = {
        dotfiles = true,
    },

    actions = {
        open_file = {
            quit_on_open = true,

        }
    },

    update_focused_file = {
        enable = false,
        update_root = false,
    },

})
