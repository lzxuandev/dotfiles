vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelp", { bg = "#222222" })
vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelpBorder", { bg = "#222222" })
vim.api.nvim_set_hl(0, "BlinkCmpSignatureHelpActiveParameter", { bg = "#222222" })
vim.api.nvim_set_hl(0, "BlinkCmpMenu", { bg = "#222222" })
vim.api.nvim_set_hl(0, "NormalFloat",  { bg = "#222222" })

require('blink.cmp').setup({
    keymap = { preset = 'super-tab' },

    appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "normal",
    },

    completion = {
        menu = {
            auto_show = true,
            auto_show_delay_ms = 0,
            max_height = 5,
            scrollbar = false,
        },
        documentation = {
            auto_show = false
        },
        ghost_text = {
            enabled = false,
            show_with_menu = false
        }
    },
    signature = {
        enabled = true,
        trigger = {
            enabled = true
        },
    },
    sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
        providers = {
            lsp = {
                transform_items = require('function.completion_semicolon').transform,
            },
        },
    },

    fuzzy = {
        implementation = "lua"
    }
})
