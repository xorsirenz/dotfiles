return {
    "rose-pine/neovim",
    name = "rose-pine",
    priority = 1000,
    lazy = false,

    config = function()
        require("rose-pine").setup({
            variant = "moon",
            dark_variant = "moon",

            styles = {
                transparency = true,
                bold = true,
                italic = true,
            },
        })

        vim.cmd.colorscheme("rose-pine")

        vim.opt.colorcolumn = "80"
    end,
}
