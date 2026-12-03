return {
    "saghen/blink.cmp",

    dependencies = {
        "saghen/blink.lib",
        "windwp/nvim-autopairs",
    },

    version = "1.*",

    opts = {
        keymap = {
            preset = "default",
            ["<CR>"] = { "fallback" },
            ["<S-CR>"] = { "accept", "fallback" },
            ["<Tab>"] = { "accept", "snippet_forward", "fallback" },
        },

        appearance = {
            nerd_font_variant = "mono",
        },

        completion = {
            documentation = {
                auto_show = true,
                auto_show_delay_ms = 300,
            },

            menu = {
                border = "rounded",
            },
        },

        sources = {
            default = {
                "lsp",
                "path",
                "snippets",
                "buffer",
            },
        },

        fuzzy = {
            implementation = "prefer_rust_with_warning",
        },
    },
}
