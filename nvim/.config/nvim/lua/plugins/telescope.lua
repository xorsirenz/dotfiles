return {
    "nvim-telescope/telescope.nvim",
    branch = "master",

    dependencies = {
        "nvim-lua/plenary.nvim",
        {
            "nvim-telescope/telescope-fzf-native.nvim",
            build = "make",
        },
    },

    config = function()
        local telescope = require("telescope")
        local builtin = require("telescope.builtin")
        local map = vim.keymap.set

        telescope.setup({
            defaults = {
                sorting_strategy = "ascending",

                layout_config = {
                    horizontal = {
                        prompt_position = "top",
                    },
                },

                mappings = {
                    i = {
                        ["<C-j>"] = "move_selection_next",
                        ["<C-k>"] = "move_selection_previous",
                    },
                },
            },

            extensions = {
                fzf = {},
            },
        })

        telescope.load_extension("fzf")
        -- Files
        map("n", "<leader>pf", builtin.find_files, { desc = "Find files" })
        map("n", "<leader>pg", builtin.git_files, { desc = "Git files" })

        -- Search
        map("n", "<leader>ps", builtin.live_grep, { desc = "Search project" })
        map("n", "<leader>pws", function() builtin.grep_string({ search = vim.fn.expand("<cword>"), }) end, { desc = "Search current word" })
        map("n", "<leader>pWs", function() builtin.grep_string({ search = vim.fn.expand("<cWORD>"), }) end, { desc = "Search current WORD" })

        -- Other
        map("n", "<leader>pd", builtin.diagnostics, { desc = "Search diagnostics" })
        map("n", "<leader>vh", builtin.help_tags, { desc = "Help tags" })
    end,
}
