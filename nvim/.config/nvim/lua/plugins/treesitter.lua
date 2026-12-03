return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",

    config = function()
        local treesitter = require("nvim-treesitter")

        treesitter.setup({})

        treesitter.install({
            "bash",
            "c",
            "css",
            "go",
            "html",
            "java",
            "javascript",
            "json",
            "lua",
            "markdown",
            "python",
            "toml",
            "typescript",
            "vim",
            "vimdoc",
            "yaml",
            "zig",
        })

        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                pcall(vim.treesitter.start, args.buf)
            end,
        })
    end,
}
