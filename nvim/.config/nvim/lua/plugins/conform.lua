
return {
    "stevearc/conform.nvim",

    opts = {
        formatters_by_ft = {
            bash = { "shfmt" },
            sh = { "shfmt" },
            c = { "clang_format" },
            cpp = { "clang_format" },
            go = { "gofmt" },
            python = { "ruff_format" },
            lua = { "stylua" },
            zig = { "zigfmt" },
            java = { "google-java-format" },
            html = { "prettier" },
            css = { "prettier" },
            javascript = { "prettier" },
            javascriptreact = { "prettier" },
            typescript = { "prettier" },
            typescriptreact = { "prettier" },
            json = { "prettier" },
            jsonc = { "prettier" },
            yaml = { "prettier" },
            markdown = { "prettier" },
            toml = { "taplo" },
            sql = { "sqlfluff" },
        },

        format_on_save = false,
    },

    keys = {
        {
            "<leader>f",
            function()
                require("conform").format({
                    async = true,
                    lsp_format = "fallback",
                })
            end,
            desc = "Format buffer",
        },
    },
}
